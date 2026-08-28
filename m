From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: 3.3 -> 3.4
Date: Fri, 28 Aug 2026 14:25:01 +0000
Message-ID: <557336.rc3881362855@nixpkgs.nixlore.dev>
In-Reply-To: <557336.patch.69749a59a654@nixpkgs.nixlore.dev>
References: <557336@nixpkgs.nixlore.dev> <557336.patch.69749a59a654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557336#discussion_r3881362855
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
> @@ -87,34 +86,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    # tests use git to compare outputs to references
> -    git init -b "test-reference"
> -    git config user.name "nobody"
> -    git config user.email "no@where"
> -    git add .
> -    git commit -m "test reference"
> +    rm  tests/load-conllu.vdj         # no 'pyconll'
> +    rm  tests/load-fec.vdj            # no 'fecfile'

```suggestion
    rm tests/load-fec.vdj             # no 'fecfile'
```
