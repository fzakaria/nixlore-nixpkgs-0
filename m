From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-09-18, pdfjs: init at 6.3.289, skia: 144-unstable-2025-12-02 -> 148-unstable-2026-04-14
Date: Fri, 11 Sep 2026 17:35:38 +0000
Message-ID: <562350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates ladybird to the latest unstable, adds the necessary dependencies and also adds mac/darwin builds.

There are a bunch of overrides due to the versions on nixpkgs not matching with the ones Ladybird requires. Feel free to make suggestions if you think that what I did is wrong/bad. https://github.com/LadybirdBrowser/ladybird/blob/master/vcpkg.json

I have also added pdfjs as a separate package even though we are not using the latest version on Ladybird. I just thought it would be a good idea to do as there are other packages that use pdfjs and they could maybe use the package on its own. We could do the same with skia were it is only being used by Ladybird itself so it is not on the latest version but I thought against that since other packages use that.

Again feel free to do any suggestions regarding these changes.

Resolves: https://github.com/NixOS/nixpkgs/issues/538210
Resolves: https://github.com/NixOS/nixpkgs/issues/393040
Resolves: https://github.com/NixOS/nixpkgs/issues/563197

Supersedes and closes: https://github.com/NixOS/nixpkgs/pull/539002

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (Currently running: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/35222754686)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/562350
base-commit: d51c8efbdc7ce06da6b901d156c88fa63fc594a7
