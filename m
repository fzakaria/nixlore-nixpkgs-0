From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Sun, 07 Sep 2025 18:18:50 +0000
Message-ID: <440688.r3194546487@nixpkgs.nixlore.dev>
In-Reply-To: <440688@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688#pullrequestreview-3194546487
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah, forgot a couple most important things -- since you're introducing a Python library, you must:
- call the package recipe with `callPackage` from `pkgs/top-level/python-packages.nix` -- unlike `pkgs/by-name`, this scope isn't populated automatically
- the commit and PR title prefix must be `python3Packages.colorize-pinyin:`, so that CI knows what exactly to evaluate and build
