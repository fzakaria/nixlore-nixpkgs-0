From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unreachable homepages
Date: Fri, 25 Sep 2026 22:09:21 +0000
Message-ID: <566973.rc4109027664@nixpkgs.nixlore.dev>
In-Reply-To: <566973.rc4109002098@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev> <566973.rc4109002098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973#discussion_r4109027664
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogue/package.nix b/pkgs/by-name/ro/rogue/package.nix
> @@ -23,7 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
>    env.NIX_CFLAGS_COMPILE = "-std=gnu17";
>  
>    meta = {
> -    homepage = "http://rogue.rogueforge.net/rogue-5-4/";

The source at http://rogue.rogueforge.net/files/rogue5.4/rogue5.4.4-src.tar.gz is **NOT** reachable. I can remove it since there are mirrors.
