From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nukeReferences/removeReferencesTo: use `replaceVarsWith` instead of `substituteAll`
Date: Wed, 28 Jan 2026 18:52:21 +0000
Message-ID: <484772.c3813227122@nixpkgs.nixlore.dev>
In-Reply-To: <484772@nixpkgs.nixlore.dev>
References: <484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484772#issuecomment-3813227122
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484772 --package tests.stdenv`
Commit: `13579012083b26931130c754c39be7eb41c66f19`

---
### `x86_64-linux`

  :white_check_mark: 88 packages built:

- tests.stdenv.ensure-no-execve-in-setup-sh
- tests.stdenv.hooks.compress-man-pages
- tests.stdenv.hooks.make-symlinks-relative (tests.stdenv.hooks.make-symlinks-relative.out2)
- tests.stdenv.hooks.make-symlinks-relative.out2.out2
- tests.stdenv.hooks.move-docs
- tests.stdenv.hooks.move-lib64
- tests.stdenv.hooks.move-sbin
- tests.stdenv.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- tests.stdenv.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- tests.stdenv.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- tests.stdenv.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- tests.stdenv.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- tests.stdenv.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- tests.stdenv.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-relative
- tests.stdenv.hooks.patch-shebangs
- tests.stdenv.hooks.prune-libtool-files
- tests.stdenv.hooks.reproducible-builds
- tests.stdenv.hooks.set-source-date-epoch-to-latest
- tests.stdenv.outputs-no-out
- tests.stdenv.structuredAttrsByDefault.hooks.compress-man-pages
- tests.stdenv.structuredAttrsByDefault.hooks.move-docs
- tests.stdenv.structuredAttrsByDefault.hooks.move-lib64
- tests.stdenv.structuredAttrsByDefault.hooks.move-sbin
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.patch-shebangs
- tests.stdenv.structuredAttrsByDefault.hooks.prune-libtool-files
- tests.stdenv.structuredAttrsByDefault.hooks.reproducible-builds
- tests.stdenv.structuredAttrsByDefault.hooks.set-source-date-epoch-to-latest
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info (tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info.info, tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info.man)
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man (tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man.info, tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man.man)
- tests.stdenv.structuredAttrsByDefault.test-concat-strings-sep
- tests.stdenv.structuredAttrsByDefault.test-concat-to
- tests.stdenv.structuredAttrsByDefault.test-golden-example-structuredAttrs
- tests.stdenv.structuredAttrsByDefault.test-prepend-append-to-var
- tests.stdenv.structuredAttrsByDefault.test-structured-env-attrset
- tests.stdenv.test-cc-wrapper-substitutions
- tests.stdenv.test-cc-wrapper-substitutions.info (tests.stdenv.test-cc-wrapper-substitutions.info.info, tests.stdenv.test-cc-wrapper-substitutions.info.man)
- tests.stdenv.test-cc-wrapper-substitutions.man (tests.stdenv.test-cc-wrapper-substitutions.man.info, tests.stdenv.test-cc-wrapper-substitutions.man.man)
- tests.stdenv.test-concat-strings-sep
- tests.stdenv.test-concat-to
- tests.stdenv.test-env-attrset
- tests.stdenv.test-inputDerivation
- tests.stdenv.test-inputDerivation-allowedReferences
- tests.stdenv.test-inputDerivation-allowedRequisites
- tests.stdenv.test-inputDerivation-disallowedReferences
- tests.stdenv.test-inputDerivation-disallowedRequisites
- tests.stdenv.test-inputDerivation-fixed-output
- tests.stdenv.test-inputDerivation-structured
- tests.stdenv.test-inputDerivation-structured-allowedReferences
- tests.stdenv.test-inputDerivation-structured-allowedRequisites
- tests.stdenv.test-inputDerivation-structured-disallowedReferences
- tests.stdenv.test-inputDerivation-structured-disallowedRequisites
- tests.stdenv.test-prepend-append-to-var
- tests.stdenv.test-structured-env-attrset
- tests.stdenv.tests-stdenv-gcc-stageCompare
