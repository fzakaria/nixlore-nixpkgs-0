From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fava-portfolio-returns: init at 2.3.0
Date: Wed, 19 Nov 2025 12:25:33 +0000
Message-ID: <461734.rc2541797226@nixpkgs.nixlore.dev>
In-Reply-To: <461734.rc2529148641@nixpkgs.nixlore.dev>
References: <461734@nixpkgs.nixlore.dev> <461734.rc2529148641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461734#discussion_r2541797226
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-portfolio-returns/default.nix b/pkgs/development/python-modules/fava-portfolio-returns/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    scipy
> +  ];
> +
> +  preInstall = ''
> +    cp ${frontend}/FavaPortfolioReturns.js src/fava_portfolio_returns/
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

Yeah I don't see how I could be, given this only uses `buildPythonPackage` and python packages as part of `python-modules/`.

I've checked the derivation as well.
