From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.formulas: init at 1.3.4
Date: Fri, 14 Aug 2026 15:50:31 +0000
Message-ID: <552348.rc3785286348@nixpkgs.nixlore.dev>
In-Reply-To: <552348.rc3784880822@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev> <552348.rc3784880822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348#discussion_r3785286348
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix b/pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "sphinxcontrib-restbuilder";
> +  version = "0.3";
> +  pyproject = true;
> +

done
