From: "ashuttl" <ashuttl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linecast: 2.1.0 -> 2.2.0
Date: Mon, 31 Aug 2026 22:56:42 +0000
Message-ID: <558608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558608
X-GitHub-Login: ashuttl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates linecast to 2.2.0 ([changelog](https://github.com/ashuttl/linecast/blob/v2.2.0/CHANGELOG.md)) and adds me — the upstream author — as a co-maintainer.

cc @KristijanZic, who kindly packaged this — thank you!

Disclosure per the automation/AI policy: this change was prepared with Claude Code (Claude Fable 5); commits carry `Assisted-by:` trailers. I reviewed the diff and the build and test output before submitting.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable: (no package or NixOS tests exist)
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558608
base-commit: 53c17c0c5051b6b5027a857a33e27f6fc75aa925
