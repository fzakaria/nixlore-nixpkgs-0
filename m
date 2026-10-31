From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Sat, 31 Oct 2026 05:54:50 +0000
Message-ID: <555294.c6539792005@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#issuecomment-6539792005
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555294 --tests --option substitute false --build-args='--rebuild'`
Commit: `beae1d1b683692b0985e0f9d41ae36767336d471`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 1 test built:

- nixpkgs-manual.tests.manpage-urls

  ✅ 12 packages built:

- nixpkgs-manual
- tests.fetchgit.prefetch-git-no-add-path
- tests.go.goModules.deleteVendor
- tests.go.goModules.env
- tests.go.goModules.modPostBuild
- tests.go.goModules.modRoot
- tests.go.goModules.overrideModAttrs
- tests.go.goModules.patches
- tests.go.goModules.proxyVendor
- tests.go.goModules.proxyVendor-modRoot
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
