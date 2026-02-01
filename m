From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] fleet: 4.76.1 -> 4.76.2
Date: Sun, 01 Feb 2026 20:50:37 +0000
Message-ID: <483082.c3831992242@nixpkgs.nixlore.dev>
In-Reply-To: <483082@nixpkgs.nixlore.dev>
References: <483082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483082#issuecomment-3831992242
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483082`
Commit: [`e43459b50d7d7f7c829334dcb0e1f6f4ae2231ef`](https://github.com/NixOS/nixpkgs/commit/e43459b50d7d7f7c829334dcb0e1f6f4ae2231ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e43459b50d7d7f7c829334dcb0e1f6f4ae2231ef..pull/483082/head))
Merge: [`4c85b6cbadcb5f135f989bc2e506257522fb11e8`](https://github.com/NixOS/nixpkgs/commit/4c85b6cbadcb5f135f989bc2e506257522fb11e8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21569732340

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483082-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dgjd1v2230ajwjz0xk4a1hx270g48qxl-fleet-4.76.2 \
  /nix/store/s4y1l2y2ghhzw8ffybzjsjbzvqh1yv0s-fleetctl-4.76.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483082-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3pkp8zkwlcgn81rmknka5w8kd7hjh294-fleet-4.76.2 \
  /nix/store/78g3k3gkl8iwch9cb3qgasnpzdc3k9ws-fleetctl-4.76.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483082-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b1gapmc0y2n4zpzbz7xxdihmbhggm2gv-fleetctl-4.76.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483082-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pd4r72r3wcfkvr45p7d90wbjbcg2qlb8-fleetctl-4.76.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fleet
- fleetctl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fleet
- fleetctl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fleet

  :white_check_mark: 1 package built:

- fleetctl

---

Error logs: `x86_64-darwin`

fleet
<pre>testing.tRunner.func1.2({0x1067c53e0, 0xc0005a5c90})
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1067c53e0?, 0xc0005a5c90?})
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x106b74c80, 0xc00027acd8})
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/fleetdm/fleet/v4/cmd/fleet.TestMaybeSendStatistics(0xc0000d3c00)
	/nix/build/nix-14783-1208532861/source/cmd/fleet/serve_test.go:77 +0xfd
testing.tRunner(0xc0000d3c00, 0x106b63398)
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/lr4c8ridl0h1p9wnpm72d3szqhcb5f0a-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/fleetdm/fleet/v4/cmd/fleet	2.923s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fleet

  :white_check_mark: 1 package built:

- fleetctl

---

Error logs: `aarch64-darwin`

fleet
<pre>testing.tRunner.func1.2({0x10632fa00, 0x1400024ed00})
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x10632fa00?, 0x1400024ed00?})
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1066def00, 0x1400014c2d0})
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/fleetdm/fleet/v4/cmd/fleet.TestMaybeSendStatistics(0x1400038c540)
	/nix/build/nix-14321-278026698/source/cmd/fleet/serve_test.go:77 +0xe0
testing.tRunner(0x1400038c540, 0x1066cd638)
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/4h3akzxlwz2c1619i9cnwlh0kyfki5r5-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/fleetdm/fleet/v4/cmd/fleet	0.069s
FAIL</pre>
