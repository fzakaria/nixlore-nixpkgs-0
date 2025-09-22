From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:20:55 +0000
Message-ID: <444470.rc2369260938@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369260938
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -59,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>    setOutputFlags = false;
>    outputDoc = "dev"; # single tiny man3 page
>  
> -  dontConfigure = stdenv.hostPlatform.isMinGW;
> +  dontConfigure = (stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin);

`isWindows`?
