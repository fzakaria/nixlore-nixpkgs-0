From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grafana: Add versionCheckHook
Date: Fri, 28 Nov 2025 16:46:20 +0000
Message-ID: <465967.c3589913527@nixpkgs.nixlore.dev>
In-Reply-To: <465967@nixpkgs.nixlore.dev>
References: <465967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465967#issuecomment-3589913527
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465967`
Commit: [`ddc1dbb01d7599e1e9216a7dbbf260571aaf6b02`](https://github.com/NixOS/nixpkgs/commit/ddc1dbb01d7599e1e9216a7dbbf260571aaf6b02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddc1dbb01d7599e1e9216a7dbbf260571aaf6b02..pull/465967/head))
Merge: [`2b3b8e27fc9e0a2561e974a1c5cb3f5c20e5e29a`](https://github.com/NixOS/nixpkgs/commit/2b3b8e27fc9e0a2561e974a1c5cb3f5c20e5e29a)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19768553143

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafana

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafana

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- grafana

---

Error logs: `x86_64-darwin`

grafana
<pre>
webpack 5.101.0 compiled with 2 warnings in 179045 ms

———————————————————————————————————————————————————————————————————————————————

 NX   Successfully ran target build for project grafana and 14 tasks it depends on

bundled plugins are no longer supported
buildPhase completed in 20 minutes 31 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-8168-1493309245/go/pkg/mod/modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/grafana/grafana/pkg/cmd/grafana	21.115s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- grafana

---

Error logs: `aarch64-darwin`

grafana
<pre>
webpack 5.101.0 compiled with 2 warnings in 91035 ms

———————————————————————————————————————————————————————————————————————————————

 NX   Successfully ran target build for project grafana and 14 tasks it depends on

bundled plugins are no longer supported
buildPhase completed in 8 minutes 50 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-6113-1581124670/go/pkg/mod/modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/grafana/grafana/pkg/cmd/grafana	0.077s
FAIL</pre>
