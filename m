From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: deprecate fold
Date: Wed, 29 Oct 2025 08:15:56 +0000
Message-ID: <456532.rc2472087212@nixpkgs.nixlore.dev>
In-Reply-To: <456532.patch.f4d36941eba6@nixpkgs.nixlore.dev>
References: <456532@nixpkgs.nixlore.dev> <456532.patch.f4d36941eba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456532#discussion_r2472087212
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -144,10 +143,9 @@ rec {
>      fold' 0;
>  
>    /**
> -    `fold` is an alias of `foldr` for historic reasons
> +    `fold` is an alias of `foldr` for historic reasons. Remove in 26.05.

This is still user facing documentation. And should conform to [documentation conventions](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#writing-function-documentation)

```suggestion
    `fold` is an alias of `foldr` for historic reasons. 
    
    ::: {.warning}
    This function will be removed in 26.05.
    :::
```
