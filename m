From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: fix some tests
Date: Thu, 21 Aug 2025 08:12:08 +0000
Message-ID: <430864.c3209488064@nixpkgs.nixlore.dev>
In-Reply-To: <430864@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864#issuecomment-3209488064
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430864 --package tests.auto-patchelf-hook --package tests.buildFHSEnv`
Commit: `3326fcd696a0e90f4d2376ec46c7b62d5f153338`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.buildFHSEnv.libtinfo

  :white_check_mark: 3 packages built:

- tests.auto-patchelf-hook.withStructuredAttrs
- tests.auto-patchelf-hook.withoutStructuredAttrs
- tests.buildFHSEnv.liblzma

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- tests.auto-patchelf-hook.withStructuredAttrs
- tests.auto-patchelf-hook.withoutStructuredAttrs
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- tests.auto-patchelf-hook.withStructuredAttrs
- tests.auto-patchelf-hook.withoutStructuredAttrs
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- tests.auto-patchelf-hook.withStructuredAttrs
- tests.auto-patchelf-hook.withoutStructuredAttrs
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo
