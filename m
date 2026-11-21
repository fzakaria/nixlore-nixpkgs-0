From: "DarkAngel-agents" <DarkAngel-agents@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests.nvidia-component-versions: check component version propagation
Date: Sat, 21 Nov 2026 12:19:39 +0000
Message-ID: <591261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591261
X-GitHub-Login: DarkAngel-agents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added evaluation tests for NVIDIA component version handling in Nixpkgs.

The tests cover default versions, explicit overrides and source revisions for nvidia-settings, nvidia-persistenced and libXNVCtrl.

No changes to the NVIDIA packages themselves.

**Testing**
- 20 evaluation combinations passed on x86_64-linux and aarch64-linux.
- 26 deliberately broken cases correctly rejected.
- nixfmt, regression checks and native test-only build passed.
- All 40 NVIDIA production derivations remained unchanged.

No NVIDIA driver download or build was required. aarch64 was evaluated, not built.

**Disclosure:** OpenAI assisted with English translation and drafting. Codex (gpt-6.1-sol), used alongside my custom agent harness with persistent project context, custom rules and automated verification, assisted with implementation and testing. I reviewed the code and results.

## Things done

- [x] Fits [[Nixpkgs contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [ ] Follows the [[automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [x] Tests in [[pkgs/test](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test)](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591261
base-commit: c3b998651c54ff8237b32d2e82055d372d76f140
