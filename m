From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yafc-ce: add update script passthru attribute
Date: Sun, 14 Jun 2026 12:59:49 +0000
Message-ID: <531653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531653
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default update script used by r-ryantm does not fetch the updated .NET dependencies, which means most updates won't get an r-ryantm PR. The `nix-update-script` *does* fetch these deps, solving the issue.

This is seen by a [recent log](https://r.ryantm.com/log/yafc-ce/2026-06-01.log) from r-ryantm showing that only the package version and hash were updated, causing a build failure because of NuGet package mismatches.

## Things done

- Built on platform:
  - Not relevant
- Tested, as applicable:
  - Not relevant
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - Not relevant
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Not relevant
- Nixpkgs Release Notes
  - Not relevant
- NixOS Release Notes
  - Not relevant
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
GitHub: https://github.com/NixOS/nixpkgs/pull/531653
base-commit: 4247ed90630da5ed0cb7e8fce54fc2a35a7058c1
