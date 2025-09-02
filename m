From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs*: remove http-parser dependency
Date: Tue, 02 Sep 2025 06:22:19 +0000
Message-ID: <439353.rc2315033636@nixpkgs.nixlore.dev>
In-Reply-To: <439353.patch.d566fed62e46@nixpkgs.nixlore.dev>
References: <439353@nixpkgs.nixlore.dev> <439353.patch.d566fed62e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439353#discussion_r2315033636
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -99,16 +98,12 @@ let
> [...]
>  
>    sharedLibDeps = {
>      inherit openssl zlib libuv;
>    }
> -  // (lib.optionalAttrs useSharedHttpParser {
> -    inherit http-parser;
> -  })
> +

```suggestion
```
