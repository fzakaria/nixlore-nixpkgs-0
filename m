From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atlantis: 0.48.2 -> 0.49.0
Date: Sun, 25 Oct 2026 14:15:28 +0000
Message-ID: <578813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578813
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/runatlantis/atlantis/compare/v0.48.2...v0.49.0

Added backport even with breaking changes due to security ++ the breaks are really around correct operation of the app as far I can tell.

- GHSA-6mjf-4m52-m5cq — **Critical:** VCS clone host not checked.
- GHSA-56q6-8vmp-v2qm — **High:** `allowed_workflows` check could be skipped.
- GHSA-5vwh-xc92-8h64 — **High:** Apply did not verify the plan file was unchanged.
- GHSA-9q39-mgw7-5789 — **High:** Symlinks could access paths outside the checkout.
- GHSA-fm5f-jg8p-x2vw — **High:** Dismissed or superseded approvals could count.
- GHSA-mwfx-fvfc-7q5w — **High:** API directory paths were not validated.
- GHSA-xgrg-fpp6-q6fm — **High:** `/api/locks` exposed metadata without an API token.
- GHSA-48vm-qqx3-7w83 — **High:** Basic-auth credentials were not compared in constant time.
- GHSA-chm7-fjpm-927x — **Medium:** Comment `-var-file` allowlist could be bypassed.
- GHSA-cxvq-66x3-pwhw — **Medium:** `state rm` ignored apply and import requirements.
- GHSA-jxcj-v552-f5q4 — **Medium:** Hidden output could appear when custom steps failed.
- GHSA-rx6x-hrg2-g435 — **Low:** GitHub App setup callback lacked CSRF protection.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578813
base-commit: 601162bad86475308d0d22acee4f5ff6a859b5cc
