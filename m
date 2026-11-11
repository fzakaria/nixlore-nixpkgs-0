From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Wed, 11 Nov 2026 05:58:59 +0000
Message-ID: <586468.rc4534527057@nixpkgs.nixlore.dev>
In-Reply-To: <586468.patch.07a7e08f4273@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev> <586468.patch.07a7e08f4273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#discussion_r4534527057
X-GitHub-Login: bjornfor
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

Why change from github to pypi?
