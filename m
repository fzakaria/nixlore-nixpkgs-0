From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sun, 21 Sep 2025 17:10:36 +0000
Message-ID: <444742.rc2366312761@nixpkgs.nixlore.dev>
In-Reply-To: <444742.r3250093683@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev> <444742.r3250093683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2366312761
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/loosen-deps.patch b/pkgs/development/python-modules/tt-topology/loosen-deps.patch
> @@ -0,0 +1,34 @@
> [...]
> +-  'matplotlib==3.7.4',
> +-  'setuptools==78.1.1',
> ++  'pre-commit>=3.5.0',
> ++  'networkx>=3.1',
> ++  'matplotlib>=3.7.4',
> ++  'setuptools>=78.1.1',
> + ]
> +

just `pythonRelaxDeps`?
