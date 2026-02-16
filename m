From: "daskladas" <daskladas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixmate: 0.7.2 -> 0.7.3, add maintainer
Date: Mon, 16 Feb 2026 17:26:16 +0000
Message-ID: <491102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491102
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nixmate from 0.7.2 to 0.7.3 and add myself as maintainer.

Changes in 0.7.3:
- Fix rebuild timer not stopping after build completion
- Cap rebuild history at 100 entries
- Add flake update toggle in Rebuild Dashboard
- Add custom NixOS config path setting

Changelog: https://github.com/daskladas/nixmate/blob/main/CHANGELOG.md

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran nixpkgs-review on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [ ] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491102
base-commit: 380e22c4135c89657c021107c33632c80a45acf9
