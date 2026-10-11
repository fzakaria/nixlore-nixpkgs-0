From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: fix homepages [8/10]
Date: Sun, 11 Oct 2026 00:52:55 +0000
Message-ID: <567135.rc4239774228@nixpkgs.nixlore.dev>
In-Reply-To: <567135.patch.149088d3f11e@nixpkgs.nixlore.dev>
References: <567135@nixpkgs.nixlore.dev> <567135.patch.149088d3f11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567135#discussion_r4239774228
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsdgames/package.nix b/pkgs/by-name/bs/bsdgames/package.nix
> @@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    homepage = "http://www.t2-project.org/packages/bsd-games.html";
> +    homepage = "https://sourceforge.net/projects/bsd-games/";

This is a fork. Use: https://t2linux.com/packages/bsd-games.html
