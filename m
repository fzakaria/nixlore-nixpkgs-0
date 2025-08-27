From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval: add a shebang to the stats comparison script
Date: Wed, 27 Aug 2025 22:43:49 +0000
Message-ID: <437697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't for CI, just for humans. I didn't do anything fancy like ensure that I was using the correct CI pinned json, but it shouldn't matter: this is just to make it easier to run the script.

## Things done

- [x] Tested basic functionality by running `ci/eval/compare/cmp-stats.py` in Nixpkgs root
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/437697
base-commit: 0e40a79efc82e840e7f58ab01c0d8e7ca6840883
