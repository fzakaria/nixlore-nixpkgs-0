From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rakec and tree-sitter-grammars.tree-sitter-rake: init at 0.7.0
Date: Fri, 02 Oct 2026 02:46:15 +0000
Message-ID: <569269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569269
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages Rake 0.7.0 as `rakec` and adds its grammar to `tree-sitter-grammars` as `tree-sitter-rake`.

- Both definitions use checked `v0.7.0` source tags. Downloaded tag archives match the unpacked hashes in the expressions.
- The compiler package runs portable Dune tests and the separate native and WebAssembly object suites. Its wrapper supplies the target compiler, assembler, linker and disassembly tools, together with WASI headers.
- Both packages built locally on x86_64-linux. The installed version test and backend checks passed for SSE2, AVX2, AVX-512F, NEON and WebAssembly whole-program output.
- Upstream compiler CI passed all 23 jobs. The synchronized grammar passed its npm, Python, Rust, Go and Swift package checks.
- The changed Nix expressions passed formatting checks and `git diff --check`.

Compiler: https://github.com/rakelang/rake/releases/tag/v0.7.0
Grammar: https://github.com/rakelang/tree-sitter-rake/releases/tag/v0.7.0
Compiler checks: https://github.com/rakelang/rake/actions/runs/37182550952
Grammar checks: https://github.com/rakelang/tree-sitter-rake/actions/runs/37176248068

Disclosure: AI was used to assist with this PR body, disclosed separately from commits as required by [CONTRIBUTING.md line 932](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#L932). I am responsible for this contribution under [CONTRIBUTING.md line 908](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#L908).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569269
base-commit: 2c684bd063472b7c1a566516b4ba501bdc2205bc
