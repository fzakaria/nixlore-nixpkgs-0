From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Fri, 01 Aug 2025 20:46:14 +0000
Message-ID: <430184.rc2248842422@nixpkgs.nixlore.dev>
In-Reply-To: <430184.rc2248713716@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev> <430184.rc2248713716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#discussion_r2248842422
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -108,6 +108,9 @@ let
>      "aarch64-windows"
>      "x86_64-windows"
>      "i686-windows"
> +    "x86_64-mingw"
> +    "i686-mingw"
> +    "aarch64-mingw"

> Since we don't support MinGW, or windows at all yet, that seems fine.

Note that the main, core use of the doubles is "what derivations are allowed to run there". I don't think there are MSVC-only or MinGW-only builders, so `xxx-windows` is probably fine?
