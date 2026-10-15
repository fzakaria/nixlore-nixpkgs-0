From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shairport-sync: 5.5.2 -> 5.6, nqptp: 1.2.8 -> 1.2.9
Date: Thu, 15 Oct 2026 11:30:02 +0000
Message-ID: <574221.rc4282401221@nixpkgs.nixlore.dev>
In-Reply-To: <574221.rc4278527740@nixpkgs.nixlore.dev>
References: <574221@nixpkgs.nixlore.dev> <574221.rc4278527740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574221#discussion_r4282401221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
> @@ -88,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>      openssl
>      popt
>      libconfig
> +    ffmpeg

```suggestion
    ffmpeg-headless
```
