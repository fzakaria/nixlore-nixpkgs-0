From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Fri, 28 Aug 2026 19:25:21 +0000
Message-ID: <556081.rc3883433326@nixpkgs.nixlore.dev>
In-Reply-To: <556081.patch.fd7214086778@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.patch.fd7214086778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3883433326
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ix/ixwebsocket/package.nix b/pkgs/by-name/ix/ixwebsocket/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  openssl,
> +  cmake,
> +  zlib,
> +  useTLS ? true,
> +}:
> +stdenv.mkDerivation rec {

`rec` --> `finalAttrs`
