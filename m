From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferron: 1.3.4 -> 1.3.5
Date: Mon, 04 Aug 2025 08:58:42 +0000
Message-ID: <430710.rc2250857295@nixpkgs.nixlore.dev>
In-Reply-To: <430710.patch.784ff588e072@nixpkgs.nixlore.dev>
References: <430710@nixpkgs.nixlore.dev> <430710.patch.784ff588e072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430710#discussion_r2250857295
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/ferron/package.nix b/pkgs/by-name/fe/ferron/package.nix
> @@ -48,7 +48,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/ferronweb/ferron";
>      changelog = "https://github.com/ferronweb/ferron/releases/tag/${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    maintainers = with lib.maintainers; [
> +      _0x4A6F
> +      GaetanLepage
> +    ];

Ideally, this would be in its own commit. Not a big deal.
