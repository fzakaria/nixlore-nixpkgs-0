From: "Liam-DeVoe" <Liam-DeVoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypothesis-jsonschema: init at 0.23.1
Date: Wed, 11 Feb 2026 18:12:33 +0000
Message-ID: <478136.rc2794751423@nixpkgs.nixlore.dev>
In-Reply-To: <478136.rc2794463987@nixpkgs.nixlore.dev>
References: <478136@nixpkgs.nixlore.dev> <478136.rc2794463987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478136#discussion_r2794751423
X-GitHub-Login: Liam-DeVoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis-jsonschema/default.nix b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pytestCheckHook,
> +  pytest-xdist,
> +}:
> +
> +buildPythonPackage {
> +  pname = "hypothesis-jsonschema";
> +  version = "0.23.1";
> +  format = "setuptools";

> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py. 

this is very confusing to a newcomer like myself!
