From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Mon, 22 Jun 2026 16:51:38 +0000
Message-ID: <534312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update darktable from 5.4.1 to 5.6.0.

 Changelog: https://github.com/darktable-org/darktable/releases/tag/release-5.6.0

Adds `potrace` as a build input required by the 5.6.0 build.

Also adds `withAi ? false` opt-in support for upstream's optional AI subsystem. The default build keeps AI disabled; users can enable it with `darktable.override { withAi = true; }`, which uses nixpkgs `onnxruntime` with `ONNXRUNTIME_OFFLINE=ON`.

 Closes #534268

 Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)

 ## Things done

 - Built on platform:
   - [x] x86_64-linux
   - [ ] aarch64-linux
   - [ ] x86_64-darwin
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
 [automation/AI policy]:
 https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
 [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
 [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
 [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
 [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
 [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534312
base-commit: 94ae3b6683917eda355d74e2346b71a6b09f7381
