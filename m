From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Fri, 20 Nov 2026 15:34:01 +0000
Message-ID: <590890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[NixOS 26.05 migration package](https://github.com/NixOS/nixpkgs/pull/591428)

- [Changelog 3.0.0 / upgrade notes](https://github.com/lklynet/aurral/releases/tag/v3.0.0)
- [Changelog 3.0.1 / upgrade notes](https://github.com/lklynet/aurral/releases/tag/v3.0.1)

```console
$ nix-build -A aurral --no-out-link --cores 2
 Test Files  394 passed (394)
      Tests  2687 passed (2687)
 Test Files  11 passed (11)
      Tests  75 passed (75)
/nix/store/y0cryxh85pwkk1h48vcxirrxjk9fydbn-aurral-3.0.1

$ nix-build -A nixosTests.aurral --no-out-link --cores 2
/nix/store/l4pw4mdjfip1zip92qa3pr3ghagl945w-vm-test-run-aurral
```

Assisted-by: OpenAI Codex (GPT-6)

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
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/590890
base-commit: 42a0c317710df48d16d5f71fb877d3d428785c25
