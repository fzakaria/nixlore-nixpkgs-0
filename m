From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-qbittorrent-exporter: 1.13.0 -> 2.0.1
Date: Sun, 31 May 2026 18:05:50 +0000
Message-ID: <526016.c4587594445@nixpkgs.nixlore.dev>
In-Reply-To: <526016@nixpkgs.nixlore.dev>
References: <526016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526016#issuecomment-4587594445
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526016`
Commit: [`1df6f20e57c4b38b2a580f6a82f5b3d7c3b1cc2d`](https://github.com/NixOS/nixpkgs/commit/1df6f20e57c4b38b2a580f6a82f5b3d7c3b1cc2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1df6f20e57c4b38b2a580f6a82f5b3d7c3b1cc2d..pull/526016/head))
Merge: [`1720d38ba5e2e020dcb1798e50056fdc27cb3566`](https://github.com/NixOS/nixpkgs/commit/1720d38ba5e2e020dcb1798e50056fdc27cb3566)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26720208136

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-qbittorrent-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-qbittorrent-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- prometheus-qbittorrent-exporter

---

prometheus-qbittorrent-exporter
<pre>testing.tRunner.func1.2({0x10584c680, 0x6b155b6882a0})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x10584c680?, 0x6b155b6882a0?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1059265a0, 0x6b155b688260})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
qbit-exp/qbit.TestAuthSuccess(0x6b155b6d2248)
	/nix/build/nix-22153-1605393928/source/qbit/auth_test.go:47 +0x70
testing.tRunner(0x6b155b6d2248, 0x105920040)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	qbit-exp/qbit	0.033s
FAIL</pre>
