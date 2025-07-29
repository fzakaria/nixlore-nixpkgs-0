From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge-unwrapped: 1.6.18 -> 1.6.19
Date: Tue, 29 Jul 2025 08:25:06 +0000
Message-ID: <426545.c3131249220@nixpkgs.nixlore.dev>
In-Reply-To: <426545@nixpkgs.nixlore.dev>
References: <426545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426545#issuecomment-3131249220
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426545`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16590584271

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gauge
- gauge-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gauge
- gauge-unwrapped

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- gauge
- gauge-unwrapped

---

Error logs: `x86_64-darwin`

gauge-unwrapped
<pre>
/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792
  in gopanic
/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:71
  in newLocalListener
/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:119
  in NewUnstartedServer
/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:106
  in NewServer
httpUtils_test.go:84
  in MySuite.TestDownloadSuccess
/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/reflect/value.go:368
  in Value.Call
/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/asm_amd64.s:1700
  in goexit
OOPS: 23 passed, 5 PANICKED
--- FAIL: Test (0.06s)
FAIL
FAIL	github.com/getgauge/gauge/util	0.614s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- gauge
- gauge-unwrapped

---

Error logs: `aarch64-darwin`

gauge-unwrapped
<pre>
/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/panic.go:792
  in gopanic
/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:71
  in newLocalListener
/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:119
  in NewUnstartedServer
/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:106
  in NewServer
httpUtils_test.go:84
  in MySuite.TestDownloadSuccess
/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/reflect/value.go:368
  in Value.Call
/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223
  in goexit
OOPS: 23 passed, 5 PANICKED
--- FAIL: Test (0.01s)
FAIL
FAIL	github.com/getgauge/gauge/util	0.023s
FAIL</pre>
