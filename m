From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Fri, 06 Nov 2026 14:42:39 +0000
Message-ID: <582477.c6687494447@nixpkgs.nixlore.dev>
In-Reply-To: <582477@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#issuecomment-6687494447
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582477`
Commit: `7fb2fc475a72286cbd31258d8d488159eb66349d`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- prometheus-paperless-exporter

---

prometheus-paperless-exporter
<pre>testing.tRunner.func1.2({0x104cc92e0, 0x6920f0388a50})
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/testing/testing.go:1977 +0x318
panic({0x104cc92e0?, 0x6920f0388a50?})
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x104dea4a0, 0x6920f039e0c0})
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/hansmi/prometheus-paperless-exporter.TestCollector.func1(0x6920f03dc908)
	/nix/var/nix/builds/nix-24932-2284730458/source/collector_test.go:51 +0x210
testing.tRunner(0x6920f03dc908, 0x6920f038a8a0)
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 36
	/nix/store/zm3sm3zv21c2jz90bh16jc7rgqfcnivs-go-1.26.10/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/hansmi/prometheus-paperless-exporter	0.298s
FAIL</pre>
