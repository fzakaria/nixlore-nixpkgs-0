From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.python-roborock: Incompatible with home-assistant 2026.2.x, requires 2026.3.x
Date: Mon, 16 Mar 2026 21:13:02 +0000
Message-ID: <500395.c4070627280@nixpkgs.nixlore.dev>
In-Reply-To: <500395@nixpkgs.nixlore.dev>
References: <500395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500395#issuecomment-4070627280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We never run linters like mypy, black, flake8 or ruff and as you have shown, we would need to exclude quite some things to even get it passed here. We are usually interested in functional tests, as linter updates often cause regressions and create quite a lot of churn.

Upstream probably runs so fast because they 36 MB of mypy cache.
