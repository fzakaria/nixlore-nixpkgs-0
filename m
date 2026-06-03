From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] alsa-{lib,utils,ucm-conf}: 1.2.15.x -> 1.2.16
Date: Wed, 03 Jun 2026 06:35:54 +0000
Message-ID: <527444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527444
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary
Bumps the ALSA suite to 1.2.16, released 2 days ago upstream.

- alsa-lib: 1.2.15.3 -> 1.2.16
- alsa-utils: 1.2.15.2 -> 1.2.16
- alsa-ucm-conf: 1.2.15.3 -> 1.2.16

### Changelogs

- alsa-lib: https://github.com/alsa-project/alsa-lib/releases/tag/v1.2.16
- alsa-utils: https://github.com/alsa-project/alsa-utils/releases/tag/v1.2.16
- alsa-ucm-conf: https://github.com/alsa-project/alsa-ucm-conf/releases/tag/v1.2.16

### Security
Fixes: #488125 (CVE-2026-25068) Without Patch

The CVE-2026-25068 fetchpatch previously applied against 1.2.15.3 has
been dropped as this is now native
(topology: decoder - add boundary check for channel mixer count).

### Additional cleanup
The alsa-ucm-conf typo fix patch (95377000) carried against 1.2.15.3
with the comment "remove with subsequent release" has been dropped as
intended

### Testing
- Built and tested on x86_64-linux
- alsa-lib multilib patch applies just fine

### Notes
Targeting staging due to the large rebuild footprint of alsa-lib. Since the patch was in the package when it hit stable release I did not see it necessary to add a backport label

### Things done
Built on platform:
- [x] x86_64-linux
- [ ] aarch64-linux
- [ ] x86_64-darwin
- [ ] aarch64-darwin
Tested, as applicable:
- [ ] NixOS tests in nixos/tests
- [ ] Package tests at passthru.tests
- [ ] Tests in lib/tests or pkgs/test
- [ ] Ran nixpkgs-review on this PR
- [x] Tested basic functionality of all binary files, usually in ./result/bin/
Nixpkgs Release Notes
- [ ] Package update: when the change is major or breaking
NixOS Release Notes
- [ ] Module addition: when adding a new NixOS module
- [ ] Module update: when the change is significant
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs
- [x] Follows the automation/AI policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527444
base-commit: 6c221462aa7c0ddead337f30d781b1b81085b5c4
