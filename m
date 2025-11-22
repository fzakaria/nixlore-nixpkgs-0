From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {millisecond,passes}: add pythonEnv to buildInputs
Date: Sat, 22 Nov 2025 16:50:48 +0000
Message-ID: <462943.rc2553239765@nixpkgs.nixlore.dev>
In-Reply-To: <462943.patch.ff05d7315937@nixpkgs.nixlore.dev>
References: <462943@nixpkgs.nixlore.dev> <462943.patch.ff05d7315937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462943#discussion_r2553239765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
> @@ -42,23 +44,24 @@ stdenv.mkDerivation (finalAttrs: {
>      meson
>      ninja
>      pkg-config
> -    (python3.withPackages (pp: [ pp.pygobject3 ]))
> +    pythonEnv

```suggestion
    python3
```
is not enough at build time?
