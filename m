From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] simplelogin: init module and package
Date: Sat, 02 May 2026 22:22:37 +0000
Message-ID: <515907.rc3177305403@nixpkgs.nixlore.dev>
In-Reply-To: <515907.patch.58e82715a62f@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev> <515907.patch.58e82715a62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907#discussion_r3177305403
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix b/pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "flask-debugtoolbar-sqlalchemy";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {

`fetchFromSourcehut` is preferred
