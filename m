From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 07 Aug 2026 02:45:43 +0000
Message-ID: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR migrates Bonfire from NGIpkgs (now archived) to Nixpkgs.
It's resurrecting https://github.com/ngi-nix/ngipkgs/pull/2155
I'm not using Bonfire myself, so I've only tested it with `nixosTests.bonfire`.

Stacked upon:
- https://github.com/NixOS/nixpkgs/pull/506184
- https://github.com/NixOS/nixpkgs/pull/583831

## Things done
- [X] Init package
- [X] Init module
- [X] Init test `nixosTests.bonfire`

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [X] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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

### Acknowledgments
- Work done as part of the [Nix@NGI](https://nixos.org/community/teams/ngi/) packaging effort.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550073
base-commit: 47115f832afd0d548bc3b3c9900d718d1f5b992d
