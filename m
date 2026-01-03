From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ffmpeg: enable MinGW cross-compilation
Date: Sat, 03 Jan 2026 21:10:03 +0000
Message-ID: <476638.rc2659152205@nixpkgs.nixlore.dev>
In-Reply-To: <476638.patch.834a7bb0abaa@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev> <476638.patch.834a7bb0abaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638#discussion_r2659152205
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
> @@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "unbound";
>    version = "1.24.2";
>  
> +  isMinGW = stdenv.hostPlatform.isMinGW;

Any reason to add it as a derivation attribute here?
