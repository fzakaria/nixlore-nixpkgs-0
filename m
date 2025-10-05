From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-builder: 0.135.0 -> 0.136.0
Date: Sun, 05 Oct 2025 22:49:34 +0000
Message-ID: <446797.c3369395872@nixpkgs.nixlore.dev>
In-Reply-To: <446797@nixpkgs.nixlore.dev>
References: <446797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446797#issuecomment-3369395872
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446797`
Commit: [`97da3e79a25d07f7fbc8fb438c5843f7fd6e4e50`](https://github.com/NixOS/nixpkgs/commit/97da3e79a25d07f7fbc8fb438c5843f7fd6e4e50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97da3e79a25d07f7fbc8fb438c5843f7fd6e4e50..pull/446797/head))
Merge: [`f1a38861f88d042d6f4c92c6dcd925b95f599032`](https://github.com/NixOS/nixpkgs/commit/f1a38861f88d042d6f4c92c6dcd925b95f599032)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18264062427

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)

  :white_check_mark: 4 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---

Error logs: `x86_64-darwin`

opentelemetry-collector-contrib
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x713
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x713
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x713
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/vjnrawhpf90f7vsa842d01099fxivli5-otelcol-contrib-0.136.0/share/bash-completion/completions/otelcol-contrib.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)

  :white_check_mark: 4 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---

Error logs: `aarch64-darwin`

opentelemetry-collector-contrib
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x5b8
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/qxp2k5kl3lbhz1csm2i44rr0vkcr3rlk-otelcol-contrib-0.136.0/share/bash-completion/completions/otelcol-contrib.bash&#x27; does not exist or has zero size
panic: panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x5b8
open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x5b8</pre>
