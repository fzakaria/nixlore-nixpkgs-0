From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 12:26:28 +0000
Message-ID: <495715.rc2877970458@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.6bc760717c87@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.6bc760717c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877970458
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kh/khmeros/package.nix b/pkgs/by-name/kh/khmeros/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  installFonts,

Speaking of arguments order, I'd put `installFonts` argument below the `fetchurl`, in all of the commits.
