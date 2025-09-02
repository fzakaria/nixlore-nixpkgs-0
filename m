From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "maintainers: require GitHub handle (documentation) (#437469)"
Date: Tue, 02 Sep 2025 00:55:38 +0000
Message-ID: <439389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439389
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR reverts "maintainers: require GitHub handle (documentation) (https://github.com/NixOS/nixpkgs/pull/437469)" (commit d3b00da0e997a091f1dca1b8f70def6ec934f17e.

The PR has been merged within maybe a day. Due to its severe impact, this wasn't supposed to happen without more in-depth evaluation and preparation:

What the author tries to do here has to a great extent already been subject to an RFC (https://github.com/NixOS/rfcs/pull/167), but it ended up not being merged. Obviously, it could not reach a community consensus back then. If the author thinks this will work out differently as of today, he should go through the RFC process to make sure the intended change is in the best interest of the community. Considering that we're talking about a community reshape here (it would currently modify who can do meaningful contributions and who can't), a quickly merged PR does hardly correspond to its impact. Furthermore, it is designed to specifically affect community members which are not reachable through GitHub, so it might need even more time for proper community feedback.

Furthermore, the PR would make changes to the handling of personal data within `nixpkgs`. Specifically, personal data which could previously be provided based on deliberate consent would become mandatory. Due to regulations of personal data usage in different jurisdictions, we should make sure to avoid legal implications before attempting something like this. The PR does not state how it's supposed to achieve this, so it would be preferable to contact the maintainers who provided data based on the old data handling, and ask them whether they consent to the intended change.

The PR should be reverted for now, with the option to re-apply it after going through the RFC process, and acquiring the consent of the affected maintainers.

@NixOS/steering

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/439389
base-commit: df85b79651fbbe0c3ef2c3a766e0e359c00872b6
