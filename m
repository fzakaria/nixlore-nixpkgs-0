From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaraco-test: 5.5.1 -> 5.6.0
Date: Mon, 05 Jan 2026 19:57:35 +0000
Message-ID: <477117.rc2662642958@nixpkgs.nixlore.dev>
In-Reply-To: <477117.rc2661883061@nixpkgs.nixlore.dev>
References: <477117@nixpkgs.nixlore.dev> <477117.rc2661883061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477117#discussion_r2662642958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-test/default.nix b/pkgs/development/python-modules/jaraco-test/default.nix
> @@ -1,54 +1,47 @@
> [...]
>    jaraco-functools,
>    jaraco-context,
> -  more-itertools,
>    jaraco-collections,
>    pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {

Yeah I know that's possible now. But shouldn't we change it treewide?
