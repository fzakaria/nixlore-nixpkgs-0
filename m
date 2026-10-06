From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: update download URL
Date: Tue, 06 Oct 2026 20:11:38 +0000
Message-ID: <570729.rc4199971089@nixpkgs.nixlore.dev>
In-Reply-To: <570729.rc4199574722@nixpkgs.nixlore.dev>
References: <570729@nixpkgs.nixlore.dev> <570729.rc4199574722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570729#discussion_r4199971089
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "0.8.0";
>  
>    src = fetchurl {

We exactly don't want the pre-generated artifacts, remember the xz hack?
