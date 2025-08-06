From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Wed, 06 Aug 2025 19:07:46 +0000
Message-ID: <429133.rc2258037622@nixpkgs.nixlore.dev>
In-Reply-To: <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2258037622
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  jdk11,
> +  ant,
> +  makeWrapper,
> +  texinfo,
> +  zip,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

Seems like nothing needs compiling with a typical c/c++ compiler provided by `stdenv`
