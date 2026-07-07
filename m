From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.8.2 -> 0.9.0
Date: Tue, 07 Jul 2026 14:32:27 +0000
Message-ID: <539021.rc3537294289@nixpkgs.nixlore.dev>
In-Reply-To: <539021.patch.5ac45438aa86@nixpkgs.nixlore.dev>
References: <539021@nixpkgs.nixlore.dev> <539021.patch.5ac45438aa86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539021#discussion_r3537294289
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -24,20 +25,38 @@
> [...]
>  }:
>  
> +let
> +  rustyV8Version = "130.0.7";
> +  rustyV8Target = stdenv.hostPlatform.rust.rustcTarget;
> +  rustyV8Hashes = {
> +    "aarch64-apple-darwin" = "1sh0y3dq0llz6hfx8qgx13sc6vjbw1xzzwfrl236wx8f9w7x1nzn";
> +    "x86_64-apple-darwin" = "1h0j3qw5ad2c83mh36pr18s1vp598rscj3zzxpl7vynzj6q321s3";

nixpkgs no longer supports x86-64_darwin
```suggestion
```
