From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: use structuredAttrs instead of passAsFile in test
Date: Fri, 01 May 2026 21:57:52 +0000
Message-ID: <515389.rc3175371606@nixpkgs.nixlore.dev>
In-Reply-To: <515389.patch.958259c3fb8c@nixpkgs.nixlore.dev>
References: <515389@nixpkgs.nixlore.dev> <515389.patch.958259c3fb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515389#discussion_r3175371606
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/tests.nix b/pkgs/by-name/tr/treefmt/tests.nix
> @@ -90,18 +90,19 @@ in
> [...]
> +        __structuredAttrs = true;
>        }
>        ''
>          export XDG_CACHE_HOME=$(mktemp -d)
>          # The example config assumes the tree root has a .git/index file
>          mkdir .git && touch .git/index
>  
>          # Copy the input file, then format it using the wrapped treefmt

```suggestion
        # Write the input file, then format it using the wrapped treefmt
```


```suggestion
        # Create the input file, then format it using the wrapped treefmt
```
