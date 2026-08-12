From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klayout: 0.30.8 -> 0.30.10
Date: Wed, 12 Aug 2026 09:39:29 +0000
Message-ID: <551803.rc3765248167@nixpkgs.nixlore.dev>
In-Reply-To: <551803.patch.38bcb89862aa@nixpkgs.nixlore.dev>
References: <551803@nixpkgs.nixlore.dev> <551803.patch.38bcb89862aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551803#discussion_r3765248167
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
> @@ -128,6 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.klayout.de/";
>      changelog = "https://www.klayout.de/development.html#${finalAttrs.version}";
>      platforms = lib.platforms.linux ++ lib.platforms.darwin;
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.gonsolo ];

Please do that in a separate commit.
`klayout: add gonsolo to maintainers`
