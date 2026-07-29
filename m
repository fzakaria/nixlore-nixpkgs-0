From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Wed, 29 Jul 2026 14:39:27 +0000
Message-ID: <528118.rc3675312339@nixpkgs.nixlore.dev>
In-Reply-To: <528118.rc3674769249@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev> <528118.rc3674769249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#discussion_r3675312339
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -112,11 +114,17 @@ in
>              hwaccel = mkEnableOption "use hardware acceleration for rendering";
>              libseat = mkOption {
>                type = types.bool;
> -              default = true;
> +              default = false;

This will not cause backward incompatibility. However, using libseat still leads to many issues, which the new default can resolve.
