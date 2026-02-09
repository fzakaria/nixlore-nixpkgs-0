From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipy: update postPatch
Date: Mon, 09 Feb 2026 10:21:11 +0000
Message-ID: <488630.rc2781796857@nixpkgs.nixlore.dev>
In-Reply-To: <488630.patch.2b85dd6c6f42@nixpkgs.nixlore.dev>
References: <488630@nixpkgs.nixlore.dev> <488630.patch.2b85dd6c6f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488630#discussion_r2781796857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -77,7 +77,7 @@ buildPythonPackage (finalAttrs: {
>    # that override globally the `numpy` attribute to point to `numpy_1`.
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "numpy>=2.0.0,<2.6" numpy
> +      --replace-fail "numpy>=2.0.0,<2.7" numpy

Thanks, I'll try to grep for these kind of substitutions next time when I'm updating Numpy.
