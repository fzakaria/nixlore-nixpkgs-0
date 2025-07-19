From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinx-version-warning: Fix build with sphinx-prompt=1.10.0
Date: Sat, 19 Jul 2025 02:25:13 +0000
Message-ID: <426455.r3035078600@nixpkgs.nixlore.dev>
In-Reply-To: <426455@nixpkgs.nixlore.dev>
References: <426455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426455#pullrequestreview-3035078600
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Should also add 
```
  postPatch = ''
    substituteInPlace docs/conf.py --replace-fail "sphinx-prompt" "sphinx_prompt"
  '';
```
to pkgs/development/python-modules/sphinx-hoverxref/default.nix.
