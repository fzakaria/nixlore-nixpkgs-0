From: "mmueller" <mmueller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: update download URL
Date: Tue, 06 Oct 2026 22:24:32 +0000
Message-ID: <570729.rc4201014071@nixpkgs.nixlore.dev>
In-Reply-To: <570729.rc4199574722@nixpkgs.nixlore.dev>
References: <570729@nixpkgs.nixlore.dev> <570729.rc4199574722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570729#discussion_r4201014071
X-GitHub-Login: mmueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "0.8.0";
>  
>    src = fetchurl {

Alright, now using `fetchFromGitHub` and made the associated changes to get a clean build. Tested with `nix-build -A cgdb` locally, package builds and runs successfully.
