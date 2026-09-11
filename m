From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libreoffice-stable: 26.2.5.2 -> 26.8.0.3
Date: Fri, 11 Sep 2026 10:45:10 +0000
Message-ID: <562239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562239
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #561627 

Sadly, no automation to say «insert a short-circuit return with this comment to that line» was used, but I am slowly starting to consider it. (Full-auto adding failing tests to the list of excluded tests without looking at them at all is obviously not ideal, though)

Will definitely self-merge on approval of an existing Nix* contributor (and CI passing), might self-merge on passing CI if there is no reaction in a few days. 

If I am touching this anyway, fixes some typos mentioned in #551328 that I did not get around to fix on their own.

Just in case: If you have Nixpkgs experience and want to be LibreOffice co-maintainer, that would be nice. Otherwise I will keep doing the current amount of lag and unreviewed self-merges (and broken features I don't even know about).

## Things done

Built `libreoffice` `libreoffice-qt` `collabora-online` `collabora-desktop`, the latter two should not change but had some patch restructuring.

Tested `libreoffice`: `scalc` `swriter` `simpress`

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562239
base-commit: 11e62f61bcc7d82612d213e2b2d38dca92eb2eb1
