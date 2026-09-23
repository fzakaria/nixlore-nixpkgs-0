From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ariadne-codegen: init at 0.19.0
Date: Wed, 23 Sep 2026 20:25:45 +0000
Message-ID: <558052.rc4086957848@nixpkgs.nixlore.dev>
In-Reply-To: <558052.rc4066168182@nixpkgs.nixlore.dev>
References: <558052@nixpkgs.nixlore.dev> <558052.rc4066168182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558052#discussion_r4086957848
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ariadne-codegen/default.nix b/pkgs/development/python-modules/ariadne-codegen/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  httpx,
> +  pydantic,
> +  ruff,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "ariadne-codegen";
> +  version = "0.19.0";
> +  pyproject = true;

Should be fixed now :)
