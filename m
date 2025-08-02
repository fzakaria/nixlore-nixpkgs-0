From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.17.1 -> 22.18.0
Date: Sat, 02 Aug 2025 10:01:13 +0000
Message-ID: <429970.rc2249189822@nixpkgs.nixlore.dev>
In-Reply-To: <429970.rc2248690822@nixpkgs.nixlore.dev>
References: <429970@nixpkgs.nixlore.dev> <429970.rc2248690822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429970#discussion_r2249189822
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -14,15 +14,11 @@ let
>      inherit openssl;
>      python = python3;
>    };
> -
> -  gypPatches = callPackage ./gyp-patches.nix {

Looks like it is used in `nodejs-20`
