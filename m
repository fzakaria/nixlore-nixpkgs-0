From: "M-Schwab" <M-Schwab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claude-code, vscode-extensions.anthropic.claude-code: 2.1.280 -> 2.1.281
Date: Wed, 23 Sep 2026 23:29:19 +0000
Message-ID: <566354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566354
X-GitHub-Login: M-Schwab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/v2.1.281/CHANGELOG.md

Both are plain update-script bumps, done together as the note in `claude-code/package.nix` describes:
- `claude-code`: `manifest.zst.json` fetched by `update.sh`; byte-identical to upstream's `2.1.281/manifest.zst.json`.
- `vscode-extensions.anthropic.claude-code`: updated via `maintainers/scripts/update.nix`; 2.1.281 is published on the Marketplace for all three platforms.

Tested on x86_64-linux:
- 2nd commit generated on `claude-code` 2.1.281
- `vscode-extensions.anthropic.claude-code.passthru.tests.bundled-claude-runs` passes (bundled binary reports `2.1.281`).
- `claude-agent-acp`, which depends on `claude-code`, builds and starts.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review wip` (diff applied onto master `085c95daf`)

---
### `x86_64-linux`

  ✅ 3 packages built:

- claude-code
- vscode-extensions.anthropic.claude-code
- claude-agent-acp

**AI disclosure:** the `claude-code` commit was prepared with opencode + Qwen3.8-Flash-Next, and the `vscode-extensions` commit with Claude Code (Claude Opus 5.5) running the update script; each carries an `Assisted-by:` trailer. Verification and this PR description were done with Claude Code (Claude Opus 5.5), and I reviewed them before submitting.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566354
base-commit: 36bc03919d4c15473365a7a91dc16b7076ec344f
