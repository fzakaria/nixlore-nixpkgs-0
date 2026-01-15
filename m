From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Thu, 15 Jan 2026 21:53:15 +0000
Message-ID: <479322.c3757056385@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#issuecomment-3757056385
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: this is from my run without the change, I'm confirming that the changes work now.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479322 --package tests.stdenv --package pkgsi686Linux.tests.stdenv`
Commit: `b166aeb1132c934f5a5cf38d283ecccdf8bcf141`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- pkgsi686Linux.tests.stdenv.hooks.patch-shebangs
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.patch-shebangs
- tests.stdenv.hooks.patch-shebangs
- tests.stdenv.structuredAttrsByDefault.hooks.patch-shebangs

  :white_check_mark: 170 packages built:

- pkgsi686Linux.tests.stdenv.ensure-no-execve-in-setup-sh
- pkgsi686Linux.tests.stdenv.hooks.compress-man-pages
- pkgsi686Linux.tests.stdenv.hooks.make-symlinks-relative (pkgsi686Linux.tests.stdenv.hooks.make-symlinks-relative.out2)
- pkgsi686Linux.tests.stdenv.hooks.make-symlinks-relative.out2.out2
- pkgsi686Linux.tests.stdenv.hooks.move-docs
- pkgsi686Linux.tests.stdenv.hooks.move-lib64
- pkgsi686Linux.tests.stdenv.hooks.move-sbin
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- pkgsi686Linux.tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-relative
- pkgsi686Linux.tests.stdenv.hooks.prune-libtool-files
- pkgsi686Linux.tests.stdenv.hooks.reproducible-builds
- pkgsi686Linux.tests.stdenv.hooks.set-source-date-epoch-to-latest
- pkgsi686Linux.tests.stdenv.outputs-no-out
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.compress-man-pages
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.move-docs
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.move-lib64
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.move-sbin
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-relative
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.prune-libtool-files
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.reproducible-builds
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.hooks.set-source-date-epoch-to-latest
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info (pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info.info, pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info.man)
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man (pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man.info, pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man.man)
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-concat-strings-sep
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-concat-to
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-golden-example-structuredAttrs
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-prepend-append-to-var
- pkgsi686Linux.tests.stdenv.structuredAttrsByDefault.test-structured-env-attrset
- pkgsi686Linux.tests.stdenv.test-cc-wrapper-substitutions
- pkgsi686Linux.tests.stdenv.test-cc-wrapper-substitutions.info (pkgsi686Linux.tests.stdenv.test-cc-wrapper-substitutions.info.info, pkgsi686Linux.tests.stdenv.test-cc-wrapper-substitutions.info.man)
- pkgsi686Linux.tests.stdenv.test-cc-wrapper-substitutions.man (pkgsi686Linux.tests.stdenv.test-cc-wrapper-substitutions.man.info, pkgsi686Linux.tests.stdenv.test-cc-wrapper-substitutions.man.man)
- pkgsi686Linux.tests.stdenv.test-concat-strings-sep
- pkgsi686Linux.tests.stdenv.test-concat-to
- pkgsi686Linux.tests.stdenv.test-env-attrset
- pkgsi686Linux.tests.stdenv.test-inputDerivation
- pkgsi686Linux.tests.stdenv.test-inputDerivation-allowedReferences
- pkgsi686Linux.tests.stdenv.test-inputDerivation-allowedRequisites
- pkgsi686Linux.tests.stdenv.test-inputDerivation-disallowedReferences
- pkgsi686Linux.tests.stdenv.test-inputDerivation-disallowedRequisites
- pkgsi686Linux.tests.stdenv.test-inputDerivation-fixed-output
- pkgsi686Linux.tests.stdenv.test-inputDerivation-structured
- pkgsi686Linux.tests.stdenv.test-inputDerivation-structured-allowedReferences
- pkgsi686Linux.tests.stdenv.test-inputDerivation-structured-allowedRequisites
- pkgsi686Linux.tests.stdenv.test-inputDerivation-structured-disallowedReferences
- pkgsi686Linux.tests.stdenv.test-inputDerivation-structured-disallowedRequisites
- pkgsi686Linux.tests.stdenv.test-prepend-append-to-var
- pkgsi686Linux.tests.stdenv.test-structured-env-attrset
- tests.stdenv.ensure-no-execve-in-setup-sh
- tests.stdenv.hooks.compress-man-pages
- tests.stdenv.hooks.make-symlinks-relative
- tests.stdenv.hooks.make-symlinks-relative.out2 (tests.stdenv.hooks.make-symlinks-relative.out2.out2)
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
