From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: 2.27.3 -> 2.31.2
Date: Wed, 05 Aug 2026 10:43:36 +0000
Message-ID: <546282.rc3719910011@nixpkgs.nixlore.dev>
In-Reply-To: <546282.rc3711849473@nixpkgs.nixlore.dev>
References: <546282@nixpkgs.nixlore.dev> <546282.rc3711849473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546282#discussion_r3719910011
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
> @@ -12,70 +13,45 @@
> [...]
> +  # required for the encoding/json/v2 and encoding/json/jsontext imports,
> +  # which are still experimental in Go 1.26
> +  # ref: https://github.com/telepresenceio/telepresence/blob/v2.31.0/build-aux/main.mk#L33
> +  env.GOEXPERIMENT = "jsonv2";
>  
>    # ldflags copied from Makefile
> -  # ref: https://github.com/telepresenceio/telepresence/blob/7a2b9f553fb51ef252df957916c7b831bd65c1ce/build-aux/main.mk#L250-L251
> +  # ref: https://github.com/telepresenceio/telepresence/blob/v2.31.0/build-aux/main.mk#L250-L251

Thanks. Applied your suggestion
