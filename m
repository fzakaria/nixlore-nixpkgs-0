From: "niteshbalusu11" <niteshbalusu11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rbitcoin: init at 0.9.0
Date: Sat, 07 Nov 2026 20:18:31 +0000
Message-ID: <584673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584673
X-GitHub-Login: niteshbalusu11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[rbitcoin](https://github.com/rbitcoin-org/rbitcoin) is a Bitcoin full node written in Rust, with pure-Rust consensus and a built-in Electrum server. Ships `rbitcoin-node` and `rbitcoin-cli`.

Tests are disabled: the consensus suite fetches Bitcoin Core's test vectors from a git submodule on demand, and the P2P suite depends on wall-clock timeouts.

AI disclosure: I used Claude Code (Claude Fable 5.1) to draft the derivation and this description, and GPT-6.1 Sol to review the result. I reviewed both, built the package, and smoke-tested the binaries on regtest myself; the aarch64 builds ran in GitHub Actions. The commits carry an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584673
base-commit: 6243396467aff62c9df8d29907b4f92058c094a4
