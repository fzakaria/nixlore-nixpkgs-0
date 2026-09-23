From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette-exporter: init at 0.23.0
Date: Wed, 23 Sep 2026 20:12:04 +0000
Message-ID: <558051.rc4086838456@nixpkgs.nixlore.dev>
In-Reply-To: <558051.rc4066165631@nixpkgs.nixlore.dev>
References: <558051@nixpkgs.nixlore.dev> <558051.rc4066165631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558051#discussion_r4086838456
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette-exporter/default.nix b/pkgs/development/python-modules/starlette-exporter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  setuptools,
> +  prometheus-client,
> +  starlette,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "starlette-exporter";
> +  version = "0.23.0";
> +  pyproject = true;

Should be fixed now :)
