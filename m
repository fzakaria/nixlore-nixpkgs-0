From: "BarutSRB" <BarutSRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] omniwm: update upstream url and homepage
Date: Sat, 19 Sep 2026 02:11:57 +0000
Message-ID: <564764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564764
X-GitHub-Login: BarutSRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OmniWM (upstream author here) moved from the personal `BarutSRB` account to the `OmniNull` organization: https://github.com/OmniNull/OmniWM. GitHub redirects the old URLs, so nothing is broken today; this updates `src.url` and `meta.homepage` to the canonical location.

The release asset and its hash are unchanged, so the fixed-output derivation and the package output are identical — no rebuild. A version bump (0.6.8 → 0.7.0) is intentionally not part of this PR.

## Things done

- [x] Built on platform(s): not applicable — fixed-output hash unchanged, package output identical
- [ ] Tested, as applicable: not applicable
- [x] Tested compilation of all packages that depend on this change: no dependents
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [x] Fits [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)

cc @mmfallacy @samiser

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564764
base-commit: dc581c9de5e9e60883fde9813238549a36d5e746
