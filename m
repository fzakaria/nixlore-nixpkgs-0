From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Tue, 27 Oct 2026 23:39:19 +0000
Message-ID: <578640.c6456298163@nixpkgs.nixlore.dev>
In-Reply-To: <578640@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#issuecomment-6456298163
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578640 --tests --package kitty --package tests.go`
Commit: `c447e1cb21711efc435e12ffeda7af072027b871`

---
### `x86_64-linux`

  ✅ 1 test built:

- kitty.tests.default

  ✅ 10 packages built:

- tests.go.goModules.proxyVendor
- tests.go.goModules.proxyVendor-modRoot
- tests.go.goModules.modRoot
- tests.go.goModules.deleteVendor
- tests.go.goModules.patches
- tests.go.goModules.modPostBuild
- tests.go.goModules.overrideModAttrs
- tests.go.goModules.env
- tests.go.build-test-binaries
- kitty
