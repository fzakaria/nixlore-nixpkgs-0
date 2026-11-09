From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] variety: 0.9.0-b1 -> 0.9.2
Date: Mon, 09 Nov 2026 18:17:16 +0000
Message-ID: <585616.rc4516293872@nixpkgs.nixlore.dev>
In-Reply-To: <585616.patch.4a89e6f51961@nixpkgs.nixlore.dev>
References: <585616@nixpkgs.nixlore.dev> <585616.patch.4a89e6f51961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585616#discussion_r4516293872
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
> @@ -115,7 +112,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        Variety also includes a range of image effects, such as oil painting and
>        blur, as well as options to layer quotes and a clock onto the background.
>      '';
> -    license = lib.licenses.gpl3Plus;
> +    license = lib.licenses.gpl3Only;

https://github.com/varietywalls/variety/blob/1532b30bc46edc7173594888297d0eab3a6bdd17/pyproject.toml#L8
