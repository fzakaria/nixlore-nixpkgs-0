From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cachetools-async: init at 0.0.5
Date: Wed, 23 Sep 2026 19:31:11 +0000
Message-ID: <558047.rc4086450228@nixpkgs.nixlore.dev>
In-Reply-To: <558047.rc4066155436@nixpkgs.nixlore.dev>
References: <558047@nixpkgs.nixlore.dev> <558047.rc4066155436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558047#discussion_r4086450228
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachetools-async/default.nix b/pkgs/development/python-modules/cachetools-async/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildPythonPackage,
> +  hatchling,
> +  cachetools,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "cachetools-async";
> +  version = "0.0.5";
> +  pyproject = true;

Should be fixed now :)
