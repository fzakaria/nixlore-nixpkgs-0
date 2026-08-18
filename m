From: "benthecarman" <benthecarman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lnd: 0.21.1-beta -> 0.21.2-beta
Date: Tue, 18 Aug 2026 20:23:22 +0000
Message-ID: <554048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554048
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates LND to the latest stable release.

Release notes: https://github.com/lightningnetwork/lnd/releases/tag/v0.21.2-beta

The release contains no new database migrations and fixes two existing
migration paths, along with channel graph memory bounds and other bug fixes.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Built `lnd` and `lncli`
- [x] Ran the package check phase
- [x] Verified both binaries report `0.21.2-beta`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554048
base-commit: e2696ae5f1fa317765a1836eef8d73da0acbdd26
