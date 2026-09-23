From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefect-redis: init at 0.2.11
Date: Wed, 23 Sep 2026 20:48:29 +0000
Message-ID: <558058.rc4087151306@nixpkgs.nixlore.dev>
In-Reply-To: <558058.rc4066137624@nixpkgs.nixlore.dev>
References: <558058@nixpkgs.nixlore.dev> <558058.rc4066137624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558058#discussion_r4087151306
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect-redis/default.nix b/pkgs/development/python-modules/prefect-redis/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  setuptools-scm,
> +  prefect,
> +  redis,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "prefect-redis";
> +  version = "0.2.11";
> +  pyproject = true;

Should be fixed now :)
