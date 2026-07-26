From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] siyuan: 3.7.1 -> 3.7.3
Date: Sun, 26 Jul 2026 00:43:41 +0000
Message-ID: <545806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545806
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Upstream changelogs: [v3.7.2](https://github.com/siyuan-note/siyuan/releases/tag/v3.7.2), [v3.7.3](https://github.com/siyuan-note/siyuan/releases/tag/v3.7.3)

Skipped `TestSyObjectBase` — upstream bug causing `windows_backslash` case to fail on Linux: siyuan-note/siyuan#18378

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545806
base-commit: 41e85e442ad1ef3001b03e099f4cc4836df284fc
