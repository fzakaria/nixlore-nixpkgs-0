From: "TomRomeo" <TomRomeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: update wrongly formatted alert in nixpkgs README.md
Date: Mon, 08 Sep 2025 17:57:20 +0000
Message-ID: <441267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441267
X-GitHub-Login: TomRomeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request includes a small fix in the pkgs/README.md where a Github Flavored Markdown [Alert](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#alerts) was not formatted correctly. Because of this, it was not displayed as a colorful Notice.

## Things done
> [!NOTE]
> As this is only a minor README adaptation, I do not think that most of the checkboxes below are applicable. (N/A)
> Please let me know if something is missing

- Built on platform:
  - (N/A) x86_64-linux
  - (N/A) aarch64-linux
  - (N/A) x86_64-darwin
  - (N/A) aarch64-darwin
- Tested, as applicable:
  - (N/A) [NixOS tests] in [nixos/tests].
  - (N/A) [Package tests] at `passthru.tests`.
  - (N/A) Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- (N/A) Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- (N/A) Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - (N/A) Package update: when the change is major or breaking.
- NixOS Release Notes
  - (N/A) Module addition: when adding a new NixOS module.
  - (N/A) Module update: when the change is significant.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/441267
base-commit: 523254407ceed8b018d4207388bfaa71b3815713
