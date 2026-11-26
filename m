From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi: 21.2 -> 22.0
Date: Thu, 26 Nov 2026 00:53:54 +0000
Message-ID: <592915.rc4702666017@nixpkgs.nixlore.dev>
In-Reply-To: <592915.rc4698001137@nixpkgs.nixlore.dev>
References: <592915@nixpkgs.nixlore.dev> <592915.rc4698001137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592915#discussion_r4702666017
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -144,25 +146,19 @@ let
> [...]
>    # We can build these externally but FindLibDvd.cmake forces us to build it
>    # them, so we currently just use them for the src.
> -  libdvdcss = fetchFromGitHub {
> -    owner = "xbmc";
> -    repo = "libdvdcss";
> -    rev = "1.4.3-Next-Nexus-Alpha2-2";
> -    hash = "sha256-CJMGH50mNAkovccNcol5ArF3zUnZKfbVB9EXyQgu5k4=";
> +  libdvdcss = fetchzip {

https://github.com/xbmc/xbmc/blob/master/tools/depends/target/libdvdcss/LIBDVDCSS-VERSION
