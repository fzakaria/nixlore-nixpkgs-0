From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubevpn: 2.8.0 -> 2.8.1
Date: Mon, 28 Jul 2025 13:57:44 +0000
Message-ID: <425740.c3127367781@nixpkgs.nixlore.dev>
In-Reply-To: <425740@nixpkgs.nixlore.dev>
References: <425740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425740#issuecomment-3127367781
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425740`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16570516102

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubevpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubevpn

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubevpn

---

Error logs: `x86_64-darwin`

kubevpn
<pre>    util_test.go:104: listen ip4:icmp: lookup localhost: no such host
panic: runtime error: invalid memory address or nil pointer dereference [recovered]
	panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x48 pc=0x104802d34]

goroutine 26 [running]:
testing.tRunner.func1.2({0x105091ae0, 0x106a8b990})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1737 +0x35e
panic({0x105091ae0?, 0x106a8b990?})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792 +0x132
github.com/wencaiwulue/kubevpn/v2/pkg/util.TestPing(0xc000103500)
	/nix/build/nix-build-kubevpn-2.8.1.drv-8298-1866512855/source/pkg/util/util_test.go:108 +0x534
testing.tRunner(0xc000103500, 0x1054819c8)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/wencaiwulue/kubevpn/v2/pkg/util	7.661s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubevpn

---

Error logs: `aarch64-darwin`

kubevpn
<pre>    util_test.go:104: listen ip4:icmp: lookup localhost: no such host
panic: runtime error: invalid memory address or nil pointer dereference [recovered]
	panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x2 addr=0x48 pc=0x1047d68a4]

goroutine 61 [running]:
testing.tRunner.func1.2({0x1050442e0, 0x1069e1af0})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1737 +0x334
panic({0x1050442e0?, 0x1069e1af0?})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/panic.go:792 +0x124
github.com/wencaiwulue/kubevpn/v2/pkg/util.TestPing(0x14000603340)
	/nix/build/nix-build-kubevpn-2.8.1.drv-7665-2203106852/source/pkg/util/util_test.go:108 +0x474
testing.tRunner(0x14000603340, 0x105434b48)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/wencaiwulue/kubevpn/v2/pkg/util	3.865s
FAIL</pre>
