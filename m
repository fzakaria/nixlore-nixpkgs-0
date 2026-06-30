From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libretro.gearsystem: init at 3.4.1
Date: Tue, 30 Jun 2026 07:23:41 +0000
Message-ID: <536914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536914
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Gearsystem libretro core for Sega Master System, Game Gear, and SG-1000 emulation.

Validation:
- `nix build --no-link .#legacyPackages.x86_64-linux.libretro.gearsystem`

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - No standalone executable is produced by libretro core packages; this PR builds the shared core artifact.
- [x] Checked the package against the relevant Nixpkgs contribution and packaging guidance.

Disclosure: I used OpenAI Codex (GPT-5) to help prepare this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536914
base-commit: ba9e3ed198e4a17334d1a16c000541e85b9115bd
