From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xpra: 6.4.4 -> 6.5.3
Date: Sat, 29 Aug 2026 11:56:38 +0000
Message-ID: <557675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557675
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates xpra to [v6.5.3](https://github.com/Xpra-org/xpra/releases/tag/v6.5.3), since @r-ryantm has been failing to update it automatically.

- The attempts to update to [v6.5](https://nixpkgs-update-logs.nix-community.org/xpra/2026-06-23.log), [v6.5.1](https://nixpkgs-update-logs.nix-community.org/xpra/2026-07-11.log), and [v6.5.2](https://nixpkgs-update-logs.nix-community.org/xpra/2026-07-29.log) failed due to Xpra-org/xpra@8f3dc99d9bb37909aa4fcb039ec6a2994a362308 and Xpra-org/xpra@bead0bc37fb7181bba396dc63483f700057742b8. The fix here is to update `patches` and `postPatch` accordingly.

- The attempt to update to [v6.5.3](https://nixpkgs-update-logs.nix-community.org/xpra/2026-08-25.log) actually only saw v6.5.2 because https://xpra.org/src/ is missing the v6.5.3 release, just as the source tarballs from prior releases v5.1.5 and v6.2 are also missing. The fix here is to replace the custom update script with the standard `nix-update-script`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557675
base-commit: e9dd8ec2ac2fa931416d8d3f43ab29905fc65bd9
