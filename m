From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 17:17:10 +0000
Message-ID: <523841.rc3305589831@nixpkgs.nixlore.dev>
In-Reply-To: <523841.rc3305371643@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev> <523841.rc3305371643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#discussion_r3305589831
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
> @@ -48,13 +47,6 @@ buildNpmPackage rec {
>  
>      cp -r ${electron_41.dist} electron-dist

You are completely right. I thought I was thorough, but I guess not.
Thanks for checking!
