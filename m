From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Sat, 30 Aug 2025 21:55:23 +0000
Message-ID: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #403112 to `staging-25.05`.


I did have to resolve a few merge conflicts, specifically:
```
        both modified:   pkgs/development/python-modules/accelerate/default.nix
        both modified:   pkgs/development/python-modules/cairosvg/default.nix
        both modified:   pkgs/development/python-modules/craft-providers/default.nix
        both modified:   pkgs/development/python-modules/langchain-community/default.nix
        deleted by us:   pkgs/development/python-modules/pypcap/default.nix
```
Otherwise this was a clean cherry-pick.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438727
base-commit: 63a256449caf2510f92c2df2d60300eb99b71fa6
