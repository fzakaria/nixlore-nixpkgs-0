From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyparty: init at 1.19.20
Date: Sun, 02 Nov 2025 11:51:06 +0000
Message-ID: <457402.rc2484775935@nixpkgs.nixlore.dev>
In-Reply-To: <457402.rc2483156027@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev> <457402.rc2483156027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402#discussion_r2484775935
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/partftpy-copyparty/default.nix b/pkgs/development/python-modules/partftpy-copyparty/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  setuptools,
> +}:
> +buildPythonPackage rec {
> +  pname = "partftpy-copyparty";
> +  version = "0.4.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/9001/partftpy/releases/download/v${version}/partftpy-${version}.tar.gz";

The repo does have a [script](https://github.com/9001/partftpy/blob/fce22ff722d51728b41a36e9c0977a11baef2888/scripts/make-pypi-release.sh) to make pypi releases, I do agree on using fetchFromGitHub tho
