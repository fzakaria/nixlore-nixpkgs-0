From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fava-portfolio-returns: init at 2.3.0
Date: Thu, 01 Jan 2026 22:27:09 +0000
Message-ID: <461734.rc2656645720@nixpkgs.nixlore.dev>
In-Reply-To: <461734.rc2529148641@nixpkgs.nixlore.dev>
References: <461734@nixpkgs.nixlore.dev> <461734.rc2529148641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461734#discussion_r2656645720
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

Did a work-around to get it working without disabling tests.
