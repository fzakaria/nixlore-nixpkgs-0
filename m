From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/customisation: add overrideVariant to preserve API in by-name migrations, fix formatting in docstring
Date: Thu, 02 Jul 2026 02:59:59 +0000
Message-ID: <537454.rc3510178587@nixpkgs.nixlore.dev>
In-Reply-To: <537454.patch.ef4291232e57@nixpkgs.nixlore.dev>
References: <537454@nixpkgs.nixlore.dev> <537454.patch.ef4291232e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454#discussion_r3510178587
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -215,6 +215,42 @@ rec {
> [...]
> +
> +      # Type
> +
> +      ```
> +      overrideVariant :: Derivation -> [String] -> AttrSet -> AttrSet -> Derivation
> +      ```
> +  */
> +  overrideVariant =

Could `mkOverrideVariant` be a more intuitive name?
