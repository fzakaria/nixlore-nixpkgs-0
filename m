From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Thu, 12 Nov 2026 17:49:36 +0000
Message-ID: <586468.rc4554189082@nixpkgs.nixlore.dev>
In-Reply-To: <586468.rc4534527057@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev> <586468.rc4534527057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#discussion_r4554189082
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,37 +1,30 @@
> [...]
>    pyproject = true;
>  
> -  src = fetchFromGitHub {
> -    owner = "robotframework";
> -    repo = "robotframework";
> -    tag = "v${version}";
> -    hash = "sha256-SSjVrbe3uBqCMEUYjrk2lxHpxzdU6QK2xvEFszhT6lc=";
> +  src = fetchPypi {

> Based on other buildPythonPackage packages and the nixpkgs manual, fetching from pypi appears to be a standard

The opposite is true. We're migrating from pypi to github (or similar) whenever possible, for supply-chain security. Please revert this change.
