From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unreachable homepages
Date: Fri, 25 Sep 2026 22:07:44 +0000
Message-ID: <566973.rc4109018934@nixpkgs.nixlore.dev>
In-Reply-To: <566973.rc4108997093@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev> <566973.rc4108997093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973#discussion_r4109018934
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nylon/package.nix b/pkgs/by-name/ny/nylon/package.nix
> @@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
>    env.NIX_CFLAGS_COMPILE = "-std=gnu17";
>  
>    meta = {
> -    homepage = "http://monkey.org/~marius/nylon";

The source is reachable: https://monkey.org/~marius/nylon/nylon-1.21.tar.gz
