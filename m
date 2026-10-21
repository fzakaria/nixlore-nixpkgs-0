From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop abaldeau
Date: Wed, 21 Oct 2026 22:55:00 +0000
Message-ID: <577089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577089
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #576595

@baldo was last active in nixpkgs in [December 2020](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+author%3Abaldo+). That is well past the 3 months in the [maintainer README](https://github.com/NixOS/nixpkgs/tree/master/maintainers?rgh-link-date=2026-10-21T22%3A35%3A23Z#losing-maintainer-status), so they can be removed as a maintainer.

@baldo, you have a week (***until Oct 28, 2026***) to object to this. Even if this goes through, you're welcome back anytime.
```
❯ rg -C 2 abaldeau
maintainers/maintainer-list.nix
517-    name = "Ashik Salahudeen";
518-  };
519:  abaldeau = {
520-    email = "andreas@baldeau.net";
521-    github = "baldo";

pkgs/data/fonts/font-awesome/default.nix
37-        platforms = lib.platforms.all;
38-        maintainers = with lib.maintainers; [
39:          abaldeau
40-          johnazoidberg
41-        ];

pkgs/by-name/we/webstorm/package.nix
42-    longDescription = "WebStorm provides an editor for HTML, JavaScript (incl. Node.js), and CSS with on-the-fly code analysis, error prevention and automated refactorings for JavaScript code.";
43-    maintainers = with lib.maintainers; [
44:      abaldeau
45-      tymscar
46-    ];
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577089
base-commit: d5b46673d3f8ab46a92b607e8bc6f68411a5a0d4
