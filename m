From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libddwaf: 2.2.0 -> 2.2.1
Date: Fri, 20 Nov 2026 22:26:59 +0000
Message-ID: <591041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591041
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/DataDog/libddwaf/releases/tag/2.2.1

Automation: nix-update 1.16.0, Codex (testing and submission), nixpkgs-review GitHub Actions

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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

### Local validation (`x86_64-linux`)
```text
Build: nix-build --no-out-link -A libddwaf -A libddwaf.tests.link -A phpExtensions.datadog_trace
Exit status: 0
	libddwaf.so => /nix/store/dzz0x8c3rm61ysscdp40qfipa4aww7qq-libddwaf-2.2.1/lib/libddwaf.so (0x000075b01fa00000)
PHP 8.5.13, ddtrace 2.0.0
```
[GitHub Actions review](https://github.com/jbiel/nixpkgs-review-gha/actions/runs/44829220126)

[Full package review report](https://github.com/NixOS/nixpkgs/pull/591041#issuecomment-7052648771)

[`x86_64-darwin` platform support](https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591041
base-commit: 0b9dcd2e9a6d0ce1ddb6c1bc0d31cb9a5e4176e5
