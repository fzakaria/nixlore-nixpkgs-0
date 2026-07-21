From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] neuropil: init at 1.0.2
Date: Tue, 21 Jul 2026 07:00:37 +0000
Message-ID: <544086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544086
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neuropil is a secure & distributed M2M cybersecurity mesh (see the [project documentation](https://pi-lar.gitlab.io/neuropil/intro.html#introduction) for more information).

Tracking: https://github.com/ngi-nix/projects/issues/601

> [!NOTE]
> - work done as part of the [Nix@NGI](https://nixos.org/community/teams/ngi/) packaging effort
> - some derivations were adapted and improved from [upstream's Nix code](https://gitlab.com/pi-lar/neuropil/-/tree/85223b0ddccfcd492075d2368e761a6fb27f9d5f/scripts/nix)
>   - we have [upstream's approval](https://gitlab.com/pi-lar/neuropil/-/work_items/115#note_3782419920) to introduce this work to Nixpkgs under the MIT license
> - this PR was assisted-by `DeepSeek V4 Flash Free`, which figured out the non-breaking spaces fix and how to use the system qcbor over the vendored one

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/544086
base-commit: 885ba4d038f10c3d17d7a92e8c3cc185b99c9158
