From: "DanEidelman" <DanEidelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] memtier-benchmark: update to 2.3.1
Date: Tue, 02 Jun 2026 08:50:10 +0000
Message-ID: <527057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527057
X-GitHub-Login: DanEidelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Updated memtier-benchmark from 2.2.2 to 2.3.1.
- Switched the source repository from redislabs/memtier_benchmark to redis/memtier_benchmark, reflecting the current upstream project location.
- Updated the source hash accordingly.
- Removed the configure.ac version patch, as upstream now correctly reports version 2.3.1.

Release notes:
- https://github.com/redis/memtier_benchmark/releases/tag/2.3.1

### Testing

- [x] Built successfully on x86_64-linux.
- [x] Verified the resulting memtier_benchmark binary was produced and is executable.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests.
  - [ ] Package tests at passthru.tests.
  - [ ] Tests in lib/tests or pkgs/test.
- [ ] Ran nixpkgs-review on this PR.
- [x] Tested basic functionality of the package binary (memtier_benchmark).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition.
  - [ ] Module update.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527057
base-commit: 3e1c1a3be76b09a651b53c7ad0eaafb8e54328a3
