From: "tristanqtn" <tristanqtn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] exegol: refactor
Date: Sun, 26 Jul 2026 12:32:46 +0000
Message-ID: <545934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545934
X-GitHub-Login: tristanqtn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump `exegol` to [5.1.11](https://github.com/ThePorgs/Exegol/releases/tag/5.1.11).
- Upstream also tightened the `docker` dependency pin (`docker~=7.1.0`) and now requires `tzlocal` unconditionally on all platforms rather than only non-Linux, so `pythonRelaxDeps`/`dependencies` are updated to match.
- Add myself (`tristanqtn`) as a co-maintainer.

## Things done
- Built on platform(s): x86_64-linux
- Tested the built binary reports the correct version: `exegol version` -> `v5.1.11`
- Ran `nixfmt` on the changed files

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545934
base-commit: 8ff36cc4da2caa4e7c81d7321dae5fa0cb3a4d0d
