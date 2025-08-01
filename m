From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.17.1 -> 22.18.0
Date: Fri, 01 Aug 2025 19:07:19 +0000
Message-ID: <429970.rc2248690822@nixpkgs.nixlore.dev>
In-Reply-To: <429970.patch.629f720b6702@nixpkgs.nixlore.dev>
References: <429970@nixpkgs.nixlore.dev> <429970.patch.629f720b6702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429970#discussion_r2248690822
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

Is this file used somewhere else? If not, perhaps we can remove it?
