From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 13:32:05 +0000
Message-ID: <506597.rc4237781512@nixpkgs.nixlore.dev>
In-Reply-To: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4237781512
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -255,15 +256,15 @@ rec {
> [...]
>  
> -    : 2\. Function argument
> +    : Function (or path to import) that takes in an attribute set composed of `autoArgs`, `args` and overridden arguments.
>  
>      `args`
>  
> -    : 3\. Function argument
> +    : Attribute set to always apply to `fn`'s arguments.

same as below :D
