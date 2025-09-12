From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 20:32:27 +0000
Message-ID: <442206.c3286747429@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3286747429
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you clarify, why xonsh "needs" this? It seems to me that both xonsh-related issues that I see mentioned here should work fine with as long as the prefixes, `sys.argv[0]`, `sys.executable`, etc all point to `python-env` instead of the original python.

After all, `xonsh` runs just fine on non-nix systems (whether it's installed in an FHS location or in a `venv` or whatever). And those systems don't have any `sitecustomize` magic. So why does `xonsh` need special handling in Nixpkgs/NixOS?
