From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Wed, 22 Jul 2026 11:49:59 +0000
Message-ID: <542581.rc3629943800@nixpkgs.nixlore.dev>
In-Reply-To: <542581.rc3610296729@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev> <542581.rc3610296729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#discussion_r3629943800
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grub/efi.nix b/nixos/tests/grub/efi.nix
> @@ -0,0 +1,42 @@
> +{ lib, ... }:
> +{
> +  name = "grub-efi";
> +
> +  meta = with lib.maintainers; {
> +    maintainers = [ tomfitzhenry ];

Done, thanks!
