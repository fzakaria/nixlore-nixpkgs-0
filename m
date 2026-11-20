From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] owntracks-recorder: 1.0.1 -> 1.0.7; add updateScript
Date: Fri, 20 Nov 2026 10:22:28 +0000
Message-ID: <590798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590798
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates OwnTracks Recorder to version 1.0.7 and adds an `updateScript`.

* [Release notes for 1.0.7](https://github.com/owntracks/recorder/releases/tag/1.0.7)
* [Release notes for 1.0.6](https://github.com/owntracks/recorder/releases/tag/1.0.6)
* [Release notes for 1.0.5](https://github.com/owntracks/recorder/releases/tag/1.0.5)
* [Release notes for 1.0.4](https://github.com/owntracks/recorder/releases/tag/1.0.4)
* [Release notes for 1.0.3](https://github.com/owntracks/recorder/releases/tag/1.0.3)
* [Release notes for 1.0.2](https://github.com/owntracks/recorder/releases/tag/1.0.2)

The included releases fix a number of CVEs:
* 1.0.7: GHSA-r4px-c5fc-chph, GHSA-8hwr-3r34-r36w
* 1.0.6: GHSA-r9p8-m74j-3h57
* 1.0.5: CVE-2026-131852 (closes #590369)

(Note: the list above initially attributed some fixes to the wrong version, it has been edited post-merge to address the inaccuracies.)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590798
base-commit: e22bbcdc8a102fe91235d951aafac55a8c1c81bf
