From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fava-portfolio-returns: init at 2.3.0
Date: Tue, 18 Nov 2025 22:09:24 +0000
Message-ID: <461734.rc2539776247@nixpkgs.nixlore.dev>
In-Reply-To: <461734.rc2529148641@nixpkgs.nixlore.dev>
References: <461734@nixpkgs.nixlore.dev> <461734.rc2529148641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461734#discussion_r2539776247
X-GitHub-Login: SuperSandro2000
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

Are you mixing multiple python versions?
