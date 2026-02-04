From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ci/github-script/lint-commits: support PRs with over 250 commits, check for "fixup!" commits
Date: Wed, 04 Feb 2026 02:03:44 +0000
Message-ID: <486796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486796
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to the end of https://github.com/NixOS/nixpkgs/pull/482364#issuecomment-3833721244.

## Things done

- Tested:
  - [x] [With the commit messages from the `python-updates` PR that prompted this](https://github.com/mdaniels5757/unconnected-nixpkgs/actions/runs/21655263957/job/62428662124?pr=79)
  - [x] [With the *valid* commit messages from the `python-updates` PR that prompted this](https://github.com/mdaniels5757/unconnected-nixpkgs/actions/runs/21655313810/job/62428799082?pr=80)
  - [x] [With a smaller PR](https://github.com/mdaniels5757/unconnected-nixpkgs/actions/runs/21655450244/job/62429201189?pr=81)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486796
base-commit: cd722fa1874cad723bfff4b2cc7e7042c8159c7c
