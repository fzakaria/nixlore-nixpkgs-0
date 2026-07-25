From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Sat, 25 Jul 2026 12:16:04 +0000
Message-ID: <538136.rc3650149074@nixpkgs.nixlore.dev>
In-Reply-To: <538136.patch.92a137d666fe@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev> <538136.patch.92a137d666fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#discussion_r3650149074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrnnoise/default.nix b/pkgs/development/python-modules/pyrnnoise/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      url = "https://files.pythonhosted.org/packages/aa/e4/9a13ede6521360341314bf90d5b687cd3f1bd4259bfea740dbc88340484a/pyrnnoise-0.4.3-py3-none-manylinux2014_aarch64.whl";
> +      hash = "sha256-FhxX4FJX4LUfGyFnXcst67jMhpA8H+LMw/60Mi5UVzI=";
> +    };
> +  };
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  format = "wheel";

same as above
