From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 13:41:18 +0000
Message-ID: <506597.rc4237804808@nixpkgs.nixlore.dev>
In-Reply-To: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4237804808
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -224,11 +224,12 @@ rec {
> [...]
> -    arguments `args`, but any missing arguments are obtained from
> -    `autoArgs`.  This function is intended to be partially
> -    parameterised, e.g.,
> +    Call the package function in the file `fn` with the required arguments
> +    automatically and make the result overridable with
> +    [`makeOverridable`](#function-library-lib.customisation.makeOverridable).
> +    The function is called with the arguments `args`, but any missing
> +    arguments are obtained from `autoArgs`.  This function is intended to be

```suggestion
    arguments are obtained from `autoArgs`.
```

Drop this. I dont know if this is true. If it is, this is somebodies opinion and should be kept out of the reference docs. We state pure behavior of functions. It seems this issue was preexisting in the docs.
