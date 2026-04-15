From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytanque: init at 0.2.1
Date: Wed, 15 Apr 2026 09:02:39 +0000
Message-ID: <510223.rc3085270968@nixpkgs.nixlore.dev>
In-Reply-To: <510223.rc3085196214@nixpkgs.nixlore.dev>
References: <510223@nixpkgs.nixlore.dev> <510223.rc3085196214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510223#discussion_r3085270968
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytanque/default.nix b/pkgs/development/python-modules/pytanque/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # build-system
> +  setuptools,
> +
> +  # dependencies
> +  typing-extensions,
> +}:
> +
> +buildPythonPackage rec {

made the mistake in all of my 3 PR's. sorry for that.
