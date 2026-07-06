From: "np" <np@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.trezor-agent: 0.12.0 -> 0.13.0
Date: Mon, 06 Jul 2026 07:36:59 +0000
Message-ID: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Update trezor-agent from 0.12.0 to 0.13.0
- Modernize packaging: `pyproject = true`, `build-system`/`dependencies`
- Add `keyrings-alt` for headless keyring backends (prevents `NoKeyringError` in minimal environments)
- Fix `pythonImportsCheck` to `trezor_agent` (was incorrectly `libagent`)
- Fix license to `lgpl3Only` (matches upstream)
- Update description to reflect GPG/age support

Supersedes #499028 — builds on @amozeo's work with packaging improvements and bug fixes.
Depends on #499027 (already merged).

pbsds edit: closes https://github.com/NixOS/nixpkgs/pull/499028

## Test plan

- [ ] `nix-build -A python3Packages.trezor-agent`
- [ ] Verify SSH agent functionality with a Trezor device
- [ ] Verify GPG agent functionality

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538899
base-commit: 065606ff881db969fecbabf0ecdc1d34950f711e
