From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 16:11:45 +0000
Message-ID: <442910.rc2349487934@nixpkgs.nixlore.dev>
In-Reply-To: <442910.rc2348995804@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.rc2348995804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2349487934
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib_mermaid";
> +  version = "1.0.0";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;

IIRC `pname` for `fetchPypi` needs to stay `sphinxcontrib_mermaid`, otherwise it results in a 404, but I will apply the other change.
