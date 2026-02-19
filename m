From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.faraday: 2.14.0 -> 2.14.1
Date: Thu, 19 Feb 2026 11:17:27 +0000
Message-ID: <492061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492061
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-25765 / https://github.com/lostisland/faraday/security/advisories/GHSA-33mh-2634-fwr2
Fixes #489340

Changes:
https://github.com/lostisland/faraday/releases/tag/v2.14.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492061`
Commit: `67dbf90e678b54a3e9de0587a4eb311fb85ac226`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- rubyPackages.faraday (rubyPackages_3_3.faraday)
- rubyPackages.github-pages (rubyPackages_3_3.github-pages)
- rubyPackages.github-pages-health-check (rubyPackages_3_3.github-pages-health-check)
- rubyPackages.jekyll-gist (rubyPackages_3_3.jekyll-gist)
- rubyPackages.jekyll-github-metadata (rubyPackages_3_3.jekyll-github-metadata)
- rubyPackages.jekyll-theme-primer (rubyPackages_3_3.jekyll-theme-primer)
- rubyPackages.octokit (rubyPackages_3_3.octokit)
- rubyPackages.sawyer (rubyPackages_3_3.sawyer)
- rubyPackages_3_4.faraday
- rubyPackages_3_4.github-pages
- rubyPackages_3_4.github-pages-health-check
- rubyPackages_3_4.jekyll-gist
- rubyPackages_3_4.jekyll-github-metadata
- rubyPackages_3_4.jekyll-theme-primer
- rubyPackages_3_4.octokit
- rubyPackages_3_4.sawyer
- rubyPackages_4_0.faraday
- rubyPackages_4_0.github-pages
- rubyPackages_4_0.github-pages-health-check
- rubyPackages_4_0.jekyll-gist
- rubyPackages_4_0.jekyll-github-metadata
- rubyPackages_4_0.jekyll-theme-primer
- rubyPackages_4_0.octokit
- rubyPackages_4_0.sawyer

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
GitHub: https://github.com/NixOS/nixpkgs/pull/492061
base-commit: ff005e77c2f58a4261ba5b6c024691a3e261f173
