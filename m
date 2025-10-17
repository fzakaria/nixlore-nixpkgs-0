From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoldat: unstable-2022-07-02 -> unstable-2024-04-21
Date: Fri, 17 Oct 2025 14:54:17 +0000
Message-ID: <452334.rc2440296842@nixpkgs.nixlore.dev>
In-Reply-To: <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
References: <452334@nixpkgs.nixlore.dev> <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452334#discussion_r2440296842
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensoldat/package.nix b/pkgs/by-name/op/opensoldat/package.nix
> @@ -13,30 +13,40 @@
> [...]
> +      python create_smod.py
>      '';
>  
> +    patches = [
> +      (fetchpatch {
> +        # https://github.com/opensoldat/base/pull/27
> +        name = "zip-timestamps.patch";
> +        url = "https://github.com/opensoldat/base/pull/27/commits/5d5312728e8a5a455b1f0be8b75ffe096573dfdb.patch";

We should use this URL which less likely to disappear.

```suggestion
        url = "https://github.com/opensoldat/base/commit/5d5312728e8a5a455b1f0be8b75ffe096573dfdb.patch";
```
