From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: 3.3 -> 3.4
Date: Mon, 31 Aug 2026 00:34:45 +0000
Message-ID: <557336.rc3890998145@nixpkgs.nixlore.dev>
In-Reply-To: <557336.rc3881361173@nixpkgs.nixlore.dev>
References: <557336@nixpkgs.nixlore.dev> <557336.rc3881361173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557336#discussion_r3890998145
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
> @@ -87,34 +86,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -
> -    # tests use git to compare outputs to references
> -    git init -b "test-reference"
> -    git config user.name "nobody"
> -    git config user.email "no@where"
> -    git add .
> -    git commit -m "test reference"
> +    rm  tests/load-conllu.vdj         # no 'pyconll'

All done
