From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: support `--specialisation` for `build-image`
Date: Sun, 11 Oct 2026 18:58:23 +0000
Message-ID: <572897.c6112532993@nixpkgs.nixlore.dev>
In-Reply-To: <572897@nixpkgs.nixlore.dev>
References: <572897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572897#issuecomment-6112532993
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 572897`
Commit: [`70ce06d50bd4225c66e2aacd192270dfd382d6f4`](https://github.com/NixOS/nixpkgs/commit/70ce06d50bd4225c66e2aacd192270dfd382d6f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70ce06d50bd4225c66e2aacd192270dfd382d6f4..pull/572897/head))
Merge: [`a1b30bacd16a774849c2b35ec14193812c1ed66d`](https://github.com/NixOS/nixpkgs/commit/a1b30bacd16a774849c2b35ec14193812c1ed66d)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/38165816855/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.latest.nixos-rebuild-ng, lixPackageSets.lix_2_95.nixos-rebuild-ng)
- nixos-rebuild-ng
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.latest.nixos-rebuild-ng)
- nixos-rebuild-ng

  :grey_question: 4 packages not supported on this runner:

- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
