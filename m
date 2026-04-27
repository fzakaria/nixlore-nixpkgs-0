From: "KiKoS0" <KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] inngest: init at 1.34.0
Date: Mon, 27 Apr 2026 02:34:47 +0000
Message-ID: <513849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513849
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [inngest](https://github.com/inngest/inngest) to nixpkgs, superseding #414522 (outdated version) and #512002 (closed in favor of #414522 because it source builds)

---

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [x] Package tests at `passthru.tests` (`testVersion` passes)
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files (`inngest --version`, `inngest dev` MCP endpoint verified)
- Nixpkgs Release Notes — N/A (new package)
- NixOS Release Notes — N/A (no module)
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513849
base-commit: 5bb269961be47a31475c9485ad83f0bbb1b5f368
