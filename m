From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] Ruby 4 0 stdlib gems
Date: Tue, 01 Dec 2026 15:05:24 +0000
Message-ID: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepare stdlib gems for default ruby 4_0 switch cf https://github.com/NixOS/nixpkgs/pull/527421

## Things done

```
  Gems added per app:

  ┌────────────────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
  │      Gem       │                                                     Apps                                                      │
  ├────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ ostruct        │ cddlc, coltrane, drake, foreman, gollum, haste-client, hexapdf, riemann-dash, riemann-tools, watson-ruby, fpm │
  ├────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ logger         │ image_optim, license_finder, one_gadget, procodile, reckon, serverspec, showoff, fpm, html-proofer            │
  ├────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ benchmark      │ html-proofer, puppet-bolt                                                                                     │
  ├────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ readline       │ _3llo, doing                                                                                                  │
  ├────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ fiddle, reline │ asmrepl                                                                                                       │
  ├────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ pstore         │ cddl                                                                                                          │
  └────────────────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────┘
```

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596139
base-commit: a0f10604f1213c3ba1bcb2ada451afa44c970ec9
