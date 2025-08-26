From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 26 Aug 2025 22:49:42 +0000
Message-ID: <437306.rc2302314828@nixpkgs.nixlore.dev>
In-Reply-To: <437306.rc2302308841@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.rc2302308841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2302314828
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -3,7 +3,7 @@
>    stdenv,
>    buildPythonPackage,
>    fetchFromGitHub,
> -  lsprotocol,
> +  lsprotocol2023,

Right, thanks! I'll change it to only ignore alpha releases though. I also use the update scripts manually to keep track of package updates, and want to catch the 2.0.0 release when it comes out.
