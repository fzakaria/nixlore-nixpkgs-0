From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: add shell completion files
Date: Mon, 13 Jul 2026 21:38:11 +0000
Message-ID: <501416.c4962933613@nixpkgs.nixlore.dev>
In-Reply-To: <501416@nixpkgs.nixlore.dev>
References: <501416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501416#issuecomment-4962933613
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501416 --additional-package vcluster.tests`
Commit: `288fd4217cc30e1e2eb954c03e3ff82c3206bd4f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vcluster.tests.version

  :white_check_mark: 1 package built:

- vcluster

---

vcluster.tests.version
<pre>	github.com/loft-sh/vcluster/cmd/vclusterctl/cmd/root.go:85
main.main
	github.com/loft-sh/vcluster/cmd/vclusterctl/main.go:17
runtime.main
	runtime/proc.go:290
runtime.goexit
	runtime/asm_amd64.s:1771
no config file
github.com/loft-sh/vcluster/pkg/platform/defaults.NewFromPath
	github.com/loft-sh/vcluster/pkg/platform/defaults/defaults.go:38
github.com/loft-sh/vcluster/cmd/vclusterctl/cmd.BuildRoot
	github.com/loft-sh/vcluster/cmd/vclusterctl/cmd/root.go:114
github.com/loft-sh/vcluster/cmd/vclusterctl/cmd.Execute
	github.com/loft-sh/vcluster/cmd/vclusterctl/cmd/root.go:85
main.main
	github.com/loft-sh/vcluster/cmd/vclusterctl/main.go:17
runtime.main
	runtime/proc.go:290
runtime.goexit
	runtime/asm_amd64.s:1771</pre>
