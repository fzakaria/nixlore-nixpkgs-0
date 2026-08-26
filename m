From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Wed, 26 Aug 2026 19:09:10 +0000
Message-ID: <543477.rc3865914130@nixpkgs.nixlore.dev>
In-Reply-To: <543477.patch.7d349cf5dbd8@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.patch.7d349cf5dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3865914130
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -113,7 +113,6 @@ stdenv.mkDerivation rec {
>    runtimeDeps = [
>      unzip
>      zip
> -    p7zip
>      xz
>      gzip
>      bzip2

we also need to add bash as a runtimeDeps, it is a new  change after internal console refactoring

https://github.com/elfmz/far2l/commit/ce671340a5f1db9d57992a2396650b720d9f68e3
