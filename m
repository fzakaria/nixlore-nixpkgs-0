From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Sun, 19 Jul 2026 09:31:20 +0000
Message-ID: <542581.rc3610296729@nixpkgs.nixlore.dev>
In-Reply-To: <542581.patch.889571cf9731@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev> <542581.patch.889571cf9731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#discussion_r3610296729
X-GitHub-Login: rnhmjoj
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

You can add myself as maintainer to all the tests.
