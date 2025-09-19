From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yap: 6.3.3 -> 7.6.0-unstable-2025-05-23
Date: Fri, 19 Sep 2025 09:38:28 +0000
Message-ID: <437730.rc2362329907@nixpkgs.nixlore.dev>
In-Reply-To: <437730.rc2321442402@nixpkgs.nixlore.dev>
References: <437730@nixpkgs.nixlore.dev> <437730.rc2321442402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437730#discussion_r2362329907
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yap/package.nix b/pkgs/by-name/ya/yap/package.nix
> @@ -31,13 +50,12 @@ stdenv.mkDerivation rec {
>    env.NIX_CFLAGS_COMPILE = "-fpermissive -fcommon";

I don't think this worked as intended: https://github.com/NixOS/nixpkgs/pull/444237
