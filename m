From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chiaki: 2.2.0 -> 2.2.0-unstable-2026-01-05
Date: Tue, 24 Feb 2026 16:16:05 +0000
Message-ID: <484071.rc2848162119@nixpkgs.nixlore.dev>
In-Reply-To: <484071.patch.dbda37df182f@nixpkgs.nixlore.dev>
References: <484071@nixpkgs.nixlore.dev> <484071.patch.dbda37df182f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484071#discussion_r2848162119
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chiaki/package.nix b/pkgs/by-name/ch/chiaki/package.nix
> @@ -30,12 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postPatch = ''
> -    substituteInPlace CMakeLists.txt --replace-fail \
> -    'cmake_minimum_required(VERSION 3.2)' \
> -    'cmake_minimum_required(VERSION 3.5)'
> -  '';
> -
>    buildInputs = [
>      ffmpeg_7 # needs avcodec_close which was removed in ffmpeg 8

We can unpin ffmpeg with this bump.
