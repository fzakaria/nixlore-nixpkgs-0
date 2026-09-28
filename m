From: "r-xyz" <r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: 3.8.0 -> 3.11.0; add update script; add ulysseszhan to maintainers
Date: Mon, 28 Sep 2026 20:23:48 +0000
Message-ID: <566080.rc4126677931@nixpkgs.nixlore.dev>
In-Reply-To: <566080.patch.0f8428d8cb19@nixpkgs.nixlore.dev>
References: <566080@nixpkgs.nixlore.dev> <566080.patch.0f8428d8cb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566080#discussion_r4126677931
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
> @@ -45,34 +52,43 @@ let
> [...]
>    ];
>    libPath = lib.makeLibraryPath packages;
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "genymotion";
> -  version = "3.8.0";
> +  version = "3.10.0";

```suggestion
  version = "3.11.0";
```

3.10.0 is not available anymore for download, 3.11.0 required.
