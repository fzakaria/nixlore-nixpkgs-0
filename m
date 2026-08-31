From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 4.2 -> 4.3
Date: Mon, 31 Aug 2026 12:47:38 +0000
Message-ID: <557973.rc3894577296@nixpkgs.nixlore.dev>
In-Reply-To: <557973.patch.ebfb44ab79ed@nixpkgs.nixlore.dev>
References: <557973@nixpkgs.nixlore.dev> <557973.patch.ebfb44ab79ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557973#discussion_r3894577296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
> @@ -36,36 +34,38 @@ in
> [...]
>      ./gcc15-fixes.patch
> -    # fix i686-linux build
> -    # https://bitbucket.org/multicoreware/x265_git/issues/1030
> -    ./fix-plt-rel.patch
>    ];
>  
> -  sourceRoot = "x265_${finalAttrs.version}/source";
> +  sourceRoot = "source/source";

```suggestion
  sourceRoot = "${finalAttrs.source.name}/source";
```
