From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 16:53:23 +0000
Message-ID: <523841.rc3305451013@nixpkgs.nixlore.dev>
In-Reply-To: <523841.rc3305370097@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev> <523841.rc3305370097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#discussion_r3305451013
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -67,17 +66,12 @@ buildNpmPackage (finalAttrs: {
>  
>      cp -r ${electron.dist} electron-dist

Actually, I think upstream has a files whitelist that prevents this
