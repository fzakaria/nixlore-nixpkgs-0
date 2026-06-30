From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] a7800: init at 5.2
Date: Tue, 30 Jun 2026 07:22:53 +0000
Message-ID: <536910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536910
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds A7800, a standalone Atari 7800 emulator forked from MAME's Atari 7800 driver.

The package installs the emulator binary as `a7800`, installs the bundled support data under `$out/opt/a7800`, and runs `a7800 -help` during install checks.

Validation:
- `nix build --no-link .#a7800`

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `versionCheckHook` runs `a7800 -help` during the build.
- [x] Checked the package against the relevant Nixpkgs contribution and packaging guidance.

Disclosure: I used OpenAI Codex (GPT-5) to help prepare this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536910
base-commit: ba9e3ed198e4a17334d1a16c000541e85b9115bd
