From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: add patch to fix crashing on darwin
Date: Mon, 21 Jul 2025 01:10:55 +0000
Message-ID: <427036.rc2218040478@nixpkgs.nixlore.dev>
In-Reply-To: <427036.rc2218032202@nixpkgs.nixlore.dev>
References: <427036@nixpkgs.nixlore.dev> <427036.rc2218032202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427036#discussion_r2218040478
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakeroot/package.nix b/pkgs/by-name/fa/fakeroot/package.nix
> @@ -14,7 +14,7 @@
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  version = "1.37.1.2";
> +  version = "1.37.1.2-unstable-2025-07-05";

Here the commit in `src` is still `upstream/1.37.1.2` instead of for example `95ead7684c4d88ef0a13bb26ec16ad3a6984934d`. Only in the latter case, and when no tag is associated with the commit, do we add `-unstable-` to the version.
