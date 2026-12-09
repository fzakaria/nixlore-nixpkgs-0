From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: rename from nixos-rebuild-ng
Date: Wed, 09 Dec 2026 22:35:57 +0000
Message-ID: <599922.c7568144148@nixpkgs.nixlore.dev>
In-Reply-To: <599922@nixpkgs.nixlore.dev>
References: <599922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599922#issuecomment-7568144148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599922 --additional-package nixos-rebuild.tests`
Commit: `0a8b1cd0622603ce7eab37050bf491676f910a57`

---
### `x86_64-linux`

  ⏩ 6 packages present in ofBorg's evaluation, but not found in the checkout:

- lixPackageSets.lix_2_95.nixos-rebuild-ng
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- lixPackageSets.stable.nixos-rebuild-ng
- nixos-rebuild-ng
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.latest.nixos-rebuild-ng

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 5 tests built:

- nixos-rebuild.tests.linters
- nixos-rebuild.tests.repl
- nixos-rebuild.tests.nixos-rebuild-specialisations
- nixos-rebuild.tests.nixos-rebuild-store-path
- nixos-rebuild.tests.nixos-rebuild-target-host

  ✅ 8 packages built:

- lixPackageSets.git.nixos-rebuild
- lixPackageSets.lix_2_96.nixos-rebuild
- lixPackageSets.stable.nixos-rebuild (lixPackageSets.latest.nixos-rebuild, lixPackageSets.lix_2_95.nixos-rebuild)
- nixos-rebuild
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
