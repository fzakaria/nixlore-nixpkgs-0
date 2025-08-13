From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Wed, 13 Aug 2025 05:55:58 +0000
Message-ID: <432872.rc2272152962@nixpkgs.nixlore.dev>
In-Reply-To: <432872.rc2272134186@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.rc2272134186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2272152962
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywidevine/default.nix b/pkgs/development/python-modules/pywidevine/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +buildPythonPackage {
> +  pname = "pywidevine";
> +  version = "1.8.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "pywidevine";
> +    version = "1.8.0";

no
