From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbang: migrate to pyproject; use tag and hash
Date: Thu, 02 Jul 2026 00:41:10 +0000
Message-ID: <530369.rc3509795932@nixpkgs.nixlore.dev>
In-Reply-To: <530369.rc3390051311@nixpkgs.nixlore.dev>
References: <530369@nixpkgs.nixlore.dev> <530369.rc3390051311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530369#discussion_r3509795932
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
> @@ -24,4 +26,4 @@ python3Packages.buildPythonApplication rec {
>      maintainers = [ lib.maintainers.madjar ];
>      platforms = lib.platforms.all;

Looking at the project, it's superseded by nix-shell shebang, let's drop it instead: https://github.com/NixOS/nixpkgs/pull/537625.
