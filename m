From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvs: init at 1.10.6
Date: Sun, 10 Aug 2025 01:19:15 +0000
Message-ID: <432062.c3172282028@nixpkgs.nixlore.dev>
In-Reply-To: <432062@nixpkgs.nixlore.dev>
References: <432062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432062#issuecomment-3172282028
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432062`

Logs: https://github.com/Iamanaws/nixpkgs-review-gha/actions/runs/16855677290

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nvs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nvs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nvs

---

Error logs: `x86_64-darwin`

nvs
<pre>testing.tRunner.func1()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1737 +0x35e
panic({0x20bd8a0?, 0xc0000940b0?})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x21432e0, 0xc000098090})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/y3owk1n/nvs/pkg/installer.newAssetServer(...)
	/nix/build/nix-build-nvs-1.10.6.drv-3065-787422691/source/pkg/installer/installer_test.go:46
github.com/y3owk1n/nvs/pkg/installer.TestDownloadAndInstall_Success_WithChecksum(0xc000082540)
	/nix/build/nix-build-nvs-1.10.6.drv-3065-787422691/source/pkg/installer/installer_test.go:67 +0xd2
testing.tRunner(0xc000082540, 0x213fc50)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/y3owk1n/nvs/pkg/installer	0.556s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nvs

---

Error logs: `aarch64-darwin`

nvs
<pre>testing.tRunner.func1()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1737 +0x334
panic({0x102cca780?, 0x140000a2c50?})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x102d4ff60, 0x140001769c0})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/y3owk1n/nvs/pkg/installer.newAssetServer(...)
	/nix/build/nix-build-nvs-1.10.6.drv-2520-516201983/source/pkg/installer/installer_test.go:46
github.com/y3owk1n/nvs/pkg/installer.TestDownloadAndInstall_Success_WithChecksum(0x14000082a80)
	/nix/build/nix-build-nvs-1.10.6.drv-2520-516201983/source/pkg/installer/installer_test.go:67 +0xb4
testing.tRunner(0x14000082a80, 0x102d4c8d0)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/y3owk1n/nvs/pkg/installer	0.021s
FAIL</pre>
