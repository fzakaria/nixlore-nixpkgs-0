From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glaze: disable SSL support by default, drop stale interop option
Date: Sat, 15 Aug 2026 21:29:28 +0000
Message-ID: <542366.rc3790304585@nixpkgs.nixlore.dev>
In-Reply-To: <542366.rc3599753613@nixpkgs.nixlore.dev>
References: <542366@nixpkgs.nixlore.dev> <542366.rc3599753613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542366#discussion_r3790304585
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
> @@ -5,8 +5,7 @@
>    cmake,
>    openssl,
>    enableSIMD ? stdenv.hostPlatform.avx2Support,
> -  enableSSL ? true,
> -  enableInterop ? true,

Added an assertion
