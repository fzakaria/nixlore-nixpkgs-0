From: "dsp" <dsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hunk: init at 0.10.0
Date: Fri, 08 May 2026 08:18:39 +0000
Message-ID: <517976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517976
X-GitHub-Login: dsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [x] `nix-build -A hunk`
  - [x] `result/bin/hunk --version`
  - [x] `result/bin/hunk skill path`
  - [x] `nix-build lib/tests/maintainers.nix`
  - [x] `git diff --check`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` (not applicable; new leaf package)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (new package)
- [x] Ensured that relevant documentation is up to date (not applicable)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Notes:

This package uses upstream Linux npm binary artifacts and marks `sourceProvenance = [ binaryNativeCode ]`. Upstream is Bun-based and this avoids vendoring Bun dependencies without a nixpkgs Bun lockfile packaging helper.

Disclosure: I have used AI assistance (Codex and Claude Code) to prepare this package, but tested the nix evaluations manually.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517976
base-commit: 5beb918968f888060952f9b544aa8d8472095203
