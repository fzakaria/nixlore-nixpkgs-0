From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bgfx: init at 1.164.9539-586
Date: Fri, 09 Oct 2026 02:28:24 +0000
Message-ID: <571957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571957
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [bgfx](https://github.com/bkaradzic/bgfx) 1.164.9539-586, providing a shared library, development files and tools prefixed with `bgfx-`.

- Pins sources by commit and hash, using the matched bx/bimg revisions.
- Uses system shader libraries, meshoptimizer, libavif and DXC on Linux; retains the accompanying Tint source.
- Fixes CMake version metadata for source archives, adapts system library integration and runtime library paths, and disables implicit floating-point contraction with GCC.
- Includes a CMake consumer test that links the installed library and runs the Noop renderer.

Basic [three-platform CI](https://github.com/uuxyz/nixpkgs/actions/runs/37822162607) and local `nixpkgs-review` have passed.

AI assistance: OpenAI Codex (GPT-6) assisted with the code and PR text; the commits include Assisted-by trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571957
base-commit: 91a5f61bd46148dc7a3e571fd908f9d3cf66c20b
