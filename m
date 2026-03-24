From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Tue, 24 Mar 2026 14:26:11 +0000
Message-ID: <502924.rc2981990246@nixpkgs.nixlore.dev>
In-Reply-To: <502924.rc2979367527@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev> <502924.rc2979367527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#discussion_r2981990246
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/gbm.nix b/pkgs/development/libraries/mesa/gbm.nix
> @@ -18,17 +18,9 @@ in
>  stdenv.mkDerivation rec {
>    pname = "mesa-libgbm";
>  
> -  # We don't use the versions from common.nix, because libgbm is a world rebuild,

Yeah, I bumped `mesa-libgbm` separately and dropped this ad-hoc fix.

- https://github.com/NixOS/nixpkgs/pull/502837
