From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 20:57:07 +0000
Message-ID: <442206.c3286800178@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3286800178
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there exisits binary (not a python script start with #!/nix/store/xxxxx-python/bin/python) that will benefit from NIX_PYTHONPATH when bundled into a python environment. So simply replace shengbang or adding sitePackges to sys.path in python scripts does not cover all the cases.
