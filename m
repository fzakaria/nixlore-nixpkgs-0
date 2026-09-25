From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unreachable homepages
Date: Fri, 25 Sep 2026 22:03:33 +0000
Message-ID: <566973.rc4108997093@nixpkgs.nixlore.dev>
In-Reply-To: <566973.patch.71eeb1c9a4ca@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev> <566973.patch.71eeb1c9a4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973#discussion_r4108997093
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nylon/package.nix b/pkgs/by-name/ny/nylon/package.nix
> @@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
>    env.NIX_CFLAGS_COMPILE = "-std=gnu17";
>  
>    meta = {
> -    homepage = "http://monkey.org/~marius/nylon";

Same here.
