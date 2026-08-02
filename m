From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [release-26.05] python3Packages.gradio-client: 2.5.0 -> 2.6.0
Date: Sun, 02 Aug 2026 21:22:55 +0000
Message-ID: <548574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548574
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.huggingface-hub: 1.10.2 -> 1.23.0**
- **python3Packages.huggingface-hub: 1.23.0 -> 1.16.0**
- **python3Packages.gradio{,-client}: unbreak**
- **python3Packages.gradio-client: 2.5.0 -> 2.6.0**

closes https://github.com/NixOS/nixpkgs/pull/548391

----

this is a partial backport of 4 PRs

* https://github.com/nixos/nixpkgs/commit/18a55b8b13448feb8610adbb83157af673d4b686 from https://github.com/NixOS/nixpkgs/pull/541370
* https://github.com/nixos/nixpkgs/commit/1b19e5e19615fcc2fab31c038c0a345c29b8aff9 from https://github.com/NixOS/nixpkgs/pull/541843
* https://github.com/NixOS/nixpkgs/commit/4fa87fa204aaaf6dd2208aa1095f3c4b4e28b95f from https://github.com/NixOS/nixpkgs/pull/546324
* https://github.com/NixOS/nixpkgs/commit/5e900f31fe3c5f96d9dd17de0c81a2a1d7a7e8a4 from https://github.com/NixOS/nixpkgs/pull/548276

All in order to keep gradio on stable in sync with unstable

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548574
base-commit: 9713013c5ea93170221ede49ca6830489189df33
