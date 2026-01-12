From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.50.16 -> 0.50.18
Date: Mon, 12 Jan 2026 17:15:24 +0000
Message-ID: <479353.c3739616888@nixpkgs.nixlore.dev>
In-Reply-To: <479353@nixpkgs.nixlore.dev>
References: <479353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479353#issuecomment-3739616888
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479353`
Commit: [`851b168371b5cf3c7b131f8195dea621d806a3d5`](https://github.com/NixOS/nixpkgs/commit/851b168371b5cf3c7b131f8195dea621d806a3d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/851b168371b5cf3c7b131f8195dea621d806a3d5..pull/479353/head))
Merge: [`5df6eaac47ca016d5b1ebc2812272c3353dd78b9`](https://github.com/NixOS/nixpkgs/commit/5df6eaac47ca016d5b1ebc2812272c3353dd78b9)

Logs: https://github.com/markus1189/nixpkgs-review-gha/actions/runs/20927364640

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k9s

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- k9s

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- k9s

---

Error logs: `x86_64-darwin`

k9s
<pre>Building subPackage ./internal/render/helm
Building subPackage ./internal/slogs
Building subPackage ./internal/tchart
Building subPackage ./internal/ui
Building subPackage ./internal/ui/dialog
Building subPackage ./internal/view
Building subPackage ./internal/view/cmd
Building subPackage ./internal/vul
Building subPackage ./internal/watch
Building subPackage ./internal/xray
buildPhase completed in 10 minutes 24 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-8840-480560881/go/pkg/mod/modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/derailed/k9s/cmd	9.554s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- k9s

---

Error logs: `aarch64-darwin`

k9s
<pre>Building subPackage ./internal/xray
buildPhase completed in 3 minutes 36 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
panic: panic: panic: open /etc/protocols: operation not permittedopen /etc/protocols: operation not permitted

goroutine 1 [running]:
open /etc/protocols: operation not permitted

goroutine 1 [running]:

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0modernc.org/libc/honnef.co/go/netdb.init.0(()
)
		modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.gomodernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go::700700 + +0x5b80x5b8

modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go:700 +0x5b8
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/8xpq3nw6iv6yn09q7vy0rlq4668i376f-k9s-0.50.18/share/bash-completion/completions/k9s.bash&#x27; does not exist or has zero size</pre>
