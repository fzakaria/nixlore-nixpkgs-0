From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 13:50:02 +0000
Message-ID: <506597.rc4237826980@nixpkgs.nixlore.dev>
In-Reply-To: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4237826980
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -67,11 +67,11 @@ rec {
> [...]
>  
> -    : 1\. Function argument
> +    : Derivation to override.
>  
>      `f`
>  
> -    : 2\. Function argument
> +    : Function called with original derivation attributes, returning attributes to override.

```suggestion
    : Function receiving the original derivation attributes, returning attributes to override.
```

State this from the functions own perspective
