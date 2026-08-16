From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Sun, 16 Aug 2026 21:24:07 +0000
Message-ID: <552774.rc3792853503@nixpkgs.nixlore.dev>
In-Reply-To: <552774.patch.c04500f01985@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.patch.c04500f01985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3792853503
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

Please mention this in the NixOS manual as a known restriction.
