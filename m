From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 13:21:54 +0000
Message-ID: <506597.rc4237755134@nixpkgs.nixlore.dev>
In-Reply-To: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4237755134
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -255,15 +256,15 @@ rec {
>  
>      `autoArgs`
>  
> -    : 1\. Function argument
> +    : Attribute set to automatically apply to `fn`'s arguments.

```suggestion
    : Attribute set to conditionally apply to `fn`'s arguments. Each argument gets supplied if the function pattern names it. i.e. `foo` gets supplied to `{  foo }`:
```
