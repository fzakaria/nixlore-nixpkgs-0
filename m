From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] various: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:45 +0000
Message-ID: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
These packages had some of their letters transposed, or incorrect capitalization.

Full inventory:
```
/nix/store/nrshw9z9q8yjf8k7ik73nvsmifh7rb9i-adcskiller-0-unstable-2024-05-19/bin/adcskiller
/nix/store/bgyxgs9r6wl5rwmj85fyaqll4xsbv106-cano-0.2.0-alpha/bin/cano
/nix/store/2njq0isjsdc11sbfqfcxcpam3wxxks0g-e-imzo-manager-1.3.0/bin/e-imzo-manager
/nix/store/sszb2rqqmncvy2591pampbf83kf9yhy4-gow-0-unstable-2025-08-13/bin/gow
/nix/store/vgh8c9x8mjb6mwal4kg918hi2djk2v28-karlyriceditor-4.1.2/bin/karlyriceditor
/nix/store/7rwrsaqyqhcban7cpklhdm8z1d91bmlf-ntpstat-0.6/bin/ntpstat
/nix/store/2zxf9mryhvhv8fgzlr22fdq3ap9z3gcb-nucleiparser-0.2.1/bin/nparse
/nix/store/wx0kdihf19slxsma5433w044zkd7rk7a-sidequest-0.10.42/bin/sidequest
/nix/store/7ivhr9985fr83gpg1lzxwyhfjm0ly360-upgrade-assistant-1.0.518/bin/upgrade-assistant
```
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559749
base-commit: 76881e0871a46137467bc2bacfd53d9104cab42c
