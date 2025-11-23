From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] changedetection-io: 0.49.4 -> 0.50.14
Date: Sun, 23 Nov 2025 03:58:33 +0000
Message-ID: <445661.rc2553756817@nixpkgs.nixlore.dev>
In-Reply-To: <445661.patch.682d91c1cf0a@nixpkgs.nixlore.dev>
References: <445661@nixpkgs.nixlore.dev> <445661.patch.682d91c1cf0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445661#discussion_r2553756817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyppeteer-ng/default.nix b/pkgs/development/python-modules/pyppeteer-ng/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyppeteer-ng";
> +  version = "2.0.0rc10";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

We do not have such old pythons, so we can omit the disabled here
