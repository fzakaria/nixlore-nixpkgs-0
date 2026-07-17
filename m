From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glaze: disable SSL support by default, drop stale interop option
Date: Fri, 17 Jul 2026 01:11:59 +0000
Message-ID: <542366.rc3599753613@nixpkgs.nixlore.dev>
In-Reply-To: <542366.patch.2c93b0ebf8d6@nixpkgs.nixlore.dev>
References: <542366@nixpkgs.nixlore.dev> <542366.patch.2c93b0ebf8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542366#discussion_r3599753613
X-GitHub-Login: khaneliman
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

issue (blocking): breaking change

Not sure how long this has been around, but it would technically be a breaking change that might warrant a warning on the argument to warn about its deprecation / removal for user's who overrode this argument.
