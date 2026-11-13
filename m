From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Fri, 13 Nov 2026 13:07:28 +0000
Message-ID: <585531.rc4563628048@nixpkgs.nixlore.dev>
In-Reply-To: <585531.rc4549270686@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.rc4549270686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4563628048
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
> @@ -153,11 +170,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Fix pkg-config path generation
>      ./pkgconfig.patch
> -
> -    # SIRIUS 7.12 removed the call_fftw_fin argument from sirius_finalize()
> -    ./sirius-7.12-finalize-api.patch

`./sirius-7.12-finalize-api.patch` still exists in the file tree.
