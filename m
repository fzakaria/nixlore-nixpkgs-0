From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] changedetection-io: 0.49.4 -> 0.50.14
Date: Sun, 23 Nov 2025 03:58:14 +0000
Message-ID: <445661.rc2553756058@nixpkgs.nixlore.dev>
In-Reply-To: <445661.patch.dcbdd66331ba@nixpkgs.nixlore.dev>
References: <445661@nixpkgs.nixlore.dev> <445661.patch.dcbdd66331ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445661#discussion_r2553756058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/price-parser/default.nix b/pkgs/development/python-modules/price-parser/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-9f/+Yw94SVvg9fl9zYR9YEMwAgKHwySG5cysPMomnA0=";
> +  };
> +
> +  dependencies = [ attrs ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

We do not care about coverage and this should be pytest-cov-stub to not slow us down in any way
