From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: 0.31.3 -> 0.31.4
Date: Sun, 26 Oct 2025 01:02:17 +0000
Message-ID: <454808.rc2463146079@nixpkgs.nixlore.dev>
In-Reply-To: <454808.patch.2f9f2dbc34a5@nixpkgs.nixlore.dev>
References: <454808@nixpkgs.nixlore.dev> <454808.patch.2f9f2dbc34a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454808#discussion_r2463146079
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
> @@ -28,6 +25,11 @@ stdenv.mkDerivation {
>      zlib
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \

```suggestion
    # https://github.com/pachterlab/splitcode/pull/46
    substituteInPlace CMakeLists.txt \
```
