From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsnes, zsnes2: migrate to by-name
Date: Sat, 13 Dec 2025 02:26:02 +0000
Message-ID: <429088.rc2615998562@nixpkgs.nixlore.dev>
In-Reply-To: <429088.patch.287ccef6844b@nixpkgs.nixlore.dev>
References: <429088@nixpkgs.nixlore.dev> <429088.patch.287ccef6844b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429088#discussion_r2615998562
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
> @@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/xyproto/zsnes";
>      description = "Maintained fork of zsnes";
>      license = lib.licenses.gpl2Plus;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ ];

since this needs a rebase, maybe you can remove this unneeded change.
