From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyparty: init at 1.19.20
Date: Sun, 02 Nov 2025 17:46:08 +0000
Message-ID: <457402.rc2484926844@nixpkgs.nixlore.dev>
In-Reply-To: <457402.rc2483156027@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev> <457402.rc2483156027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402#discussion_r2484926844
X-GitHub-Login: shelvacu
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

This is fixed for the `partftpy` package; for copyparty this would require converting https://github.com/9001/copyparty/blob/hovudstraum/scripts/deps-docker/Dockerfile to nix which would be a lot of work.
