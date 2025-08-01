From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dep-scan: bump, fix error when scanning projects
Date: Fri, 01 Aug 2025 08:42:45 +0000
Message-ID: <429238.rc2247344975@nixpkgs.nixlore.dev>
In-Reply-To: <429238.patch.2d696e88de69@nixpkgs.nixlore.dev>
References: <429238@nixpkgs.nixlore.dev> <429238.patch.2d696e88de69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429238#discussion_r2247344975
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pytestCheckHook
> +    pytest-cov-stub
> +  ];
> +
> +  meta = {
> +    description = "Analysis library for owasp depscan";
> +    homepage = "https://pypi.org/project/ds-analysis-lib/";
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];

Don't forget NGI team (also for the others)
