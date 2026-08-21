From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Fri, 21 Aug 2026 15:03:34 +0000
Message-ID: <552774.rc3831312031@nixpkgs.nixlore.dev>
In-Reply-To: <552774.rc3792853503@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.rc3792853503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3831312031
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
> @@ -29,7 +29,9 @@ makeTest {
>          powerManagement.resumeCommands = "systemctl --no-block restart backdoor.service";
>  
>          virtualisation.emptyDiskImages = [ (2 * config.virtualisation.memorySize) ];
> +        # virtiofs doesn't support hibernation

I mean, I do get the concept that hibernation means I can't share anything because the other side is in hibernate :D 

It sounded like the test would regress now making the feature generally unusable, but with your context that makes sense now, resolving.
