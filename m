From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Wed, 11 Nov 2026 16:59:35 +0000
Message-ID: <586468.rc4540815449@nixpkgs.nixlore.dev>
In-Reply-To: <586468.rc4534527057@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev> <586468.rc4534527057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#discussion_r4540815449
X-GitHub-Login: GiggleSquid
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

As said in the checkPhase review:
> As I'm writing this I have also realised that the pypi source doesn't contain the tests, so I'll be reverting that change too
