From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 13:39:07 +0000
Message-ID: <506597.rc4237799381@nixpkgs.nixlore.dev>
In-Reply-To: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4237799381
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -224,11 +224,12 @@ rec {
> [...]
>  
>    /**
> -    Call the package function in the file `fn` with the required
> -    arguments automatically.  The function is called with the
> -    arguments `args`, but any missing arguments are obtained from
> -    `autoArgs`.  This function is intended to be partially
> -    parameterised, e.g.,
> +    Call the package function in the file `fn` with the required arguments

present tense ;) 


```suggestion
    Calls the package function in the file `fn` filling in each argument in order, matching the name in:

1. `args` 
2. `autoArgs`

```
