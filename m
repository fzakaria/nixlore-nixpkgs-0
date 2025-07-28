From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor package definitions in by-name/ws folder.
Date: Mon, 28 Jul 2025 19:45:04 +0000
Message-ID: <429166.rc2237707311@nixpkgs.nixlore.dev>
In-Reply-To: <429166.patch.8e8f937c7620@nixpkgs.nixlore.dev>
References: <429166@nixpkgs.nixlore.dev> <429166.patch.8e8f937c7620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429166#discussion_r2237707311
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -4,28 +4,30 @@
>    wsjtx,
>  }:
>  
> -wsjtx.overrideAttrs (old: rec {
> -  pname = "wsjtz";
> -  version = "2.7.0-rc7-1.48";
> +wsjtx.overrideAttrs (
> +  old: finalAttrs: {

Actually the order is opposite: final, then prev
