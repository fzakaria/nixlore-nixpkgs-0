From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: add patch to fix crashing on darwin
Date: Mon, 21 Jul 2025 01:01:58 +0000
Message-ID: <427036.rc2218036986@nixpkgs.nixlore.dev>
In-Reply-To: <427036.rc2218032202@nixpkgs.nixlore.dev>
References: <427036@nixpkgs.nixlore.dev> <427036.rc2218032202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427036#discussion_r2218036986
X-GitHub-Login: dibenzepin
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

*facepalm* you're right, and it keeps working because i didn't remove the hash
