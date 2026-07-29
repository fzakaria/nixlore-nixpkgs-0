From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclone: unstable-2023-09-12->0.9.3
Date: Wed, 29 Jul 2026 13:48:54 +0000
Message-ID: <546899.rc3674874550@nixpkgs.nixlore.dev>
In-Reply-To: <546899.rc3672082994@nixpkgs.nixlore.dev>
References: <546899@nixpkgs.nixlore.dev> <546899.rc3672082994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546899#discussion_r3674874550
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyclone/package.nix b/pkgs/by-name/cy/cyclone/package.nix
> @@ -5,15 +5,15 @@
>    puredata,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "cyclone";
> -  version = "unstable-2023-09-12";
> +  version = "0.9.3";

I tried this first, but I was getting some weird compile errors.  I was hoping to fix the version here and maybe come back to look into it later.
