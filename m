From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-integrale: fix C++20 compile
Date: Sat, 14 Nov 2026 05:50:42 +0000
Message-ID: <587968.rc4571797371@nixpkgs.nixlore.dev>
In-Reply-To: <587968.patch.92f9d789b2ad@nixpkgs.nixlore.dev>
References: <587968@nixpkgs.nixlore.dev> <587968.patch.92f9d789b2ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587968#discussion_r4571797371
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latte-integrale/package.nix b/pkgs/by-name/la/latte-integrale/package.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
>      cddlib
>    ];
>  
> +  env.CXXFLAGS = "-std=gnu++17";

```suggestion
  makeFlags = [ "CXXFLAGS=-std=gnu++17" ];
```
