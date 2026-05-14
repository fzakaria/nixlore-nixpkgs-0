From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kanidm_1_9: 1.9.3 -> 1.9.4; kanidm_1_10: 1.10.1 -> 1.10.2
Date: Thu, 14 May 2026 07:05:36 +0000
Message-ID: <520023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520023
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
- https://github.com/kanidm/kanidm/releases/tag/v1.9.4
- https://github.com/kanidm/kanidm/releases/tag/v1.10.2

Advisory: https://github.com/kanidm/kanidm/security/advisories/GHSA-xxwr-vvr3-2g9f

## Things done

- Built on platform:
  - [x] x86_64-linux
    - [x] /nix/store/1mwaqxlqhjcw9jbb9w3a1qmayjg7qg6f-kanidm-1.9.4
    - [x] /nix/store/dr7dhgckbsjdqif7faqp3av7by84k4fi-kanidm-1.10.2
    - [x] /nix/store/l3pv7439dzfbhyjqaiag6dynymq2pw3m-kanidm-with-secret-provisioning-1.10.2
    - [x] /nix/store/j489mn1r5xxzwnrfvi8ygmsf80kcx4xs-kanidm-with-secret-provisioning-1.9.4
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/520023
base-commit: 62b115397ad52504108116da8e005821e4632185
