From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libretro.jollycv: init at 0-unstable-2026-04-02
Date: Tue, 30 Jun 2026 08:31:26 +0000
Message-ID: <536947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536947
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the JollyCV libretro core for ColecoVision, CreatiVision, and My Vision emulation.

Validation:
- `nix build --no-link .#legacyPackages.x86_64-linux.libretro.jollycv`

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - No standalone binary; this PR adds a libretro core artifact, and the core builds successfully.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md, and the automation/AI policy.

Disclosure: I used OpenAI Codex (GPT-5) to help prepare this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536947
base-commit: ba9e3ed198e4a17334d1a16c000541e85b9115bd
