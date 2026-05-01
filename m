From: "misogihagi" <misogihagi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghasec: init at 0.15.0
Date: Fri, 01 May 2026 14:59:51 +0000
Message-ID: <515502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515502
X-GitHub-Login: misogihagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `ghasec`, a CLI tool for Catch security risks in your GitHub Actions workflows. 

- **Homepage**: https://github.com/koki-develop/ghasec
- **License**: MIT

I have verified the build and basic functionality on `x86_64-linux`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
    - Ran `./result/bin/awesome-go-cli --version` and verified output.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515502
base-commit: 9aa0e37eb2552d20cc4aad4dd57fff06be9b286a
