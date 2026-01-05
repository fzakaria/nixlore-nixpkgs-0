From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaraco-test: 5.5.1 -> 5.6.0
Date: Mon, 05 Jan 2026 15:26:14 +0000
Message-ID: <477117.rc2661883061@nixpkgs.nixlore.dev>
In-Reply-To: <477117.patch.3cc8edd2ccb9@nixpkgs.nixlore.dev>
References: <477117@nixpkgs.nixlore.dev> <477117.patch.3cc8edd2ccb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477117#discussion_r2661883061
X-GitHub-Login: mweinelt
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

```suggestion
buildPythonPackage (finalAttrs: {
```

etc. fyi
