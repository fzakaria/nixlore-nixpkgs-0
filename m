From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rain-bittorrent: 2.2.1 -> 2.2.2
Date: Sat, 13 Sep 2025 19:42:23 +0000
Message-ID: <442715.c3288769418@nixpkgs.nixlore.dev>
In-Reply-To: <442715@nixpkgs.nixlore.dev>
References: <442715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442715#issuecomment-3288769418
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442715`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17701139795

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rain-bittorrent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rain-bittorrent

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rain-bittorrent

---

Error logs: `x86_64-darwin`

rain-bittorrent
<pre>Building subPackage ./internal/unchoker
Building subPackage ./internal/urldownloader
Building subPackage ./internal/verifier
Building subPackage ./internal/webseedsource
Building subPackage ./rainrpc
Building subPackage ./torrent
buildPhase completed in 1 minutes 41 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/cenkalti/rain/v2/internal/addrlist	0.425s
ok  	github.com/cenkalti/rain/v2/internal/bitfield	0.407s
ok  	github.com/cenkalti/rain/v2/internal/blocklist	0.487s
ok  	github.com/cenkalti/rain/v2/internal/blocklist/stree	0.395s
--- FAIL: TestUnencrypted (0.01s)
    conn_test.go:23: listen tcp 0.0.0.0:0: bind: operation not permitted
--- FAIL: TestEncrypted (0.00s)
    conn_test.go:78: listen tcp 0.0.0.0:0: bind: operation not permitted
FAIL
FAIL	github.com/cenkalti/rain/v2/internal/btconn	0.391s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rain-bittorrent

---

Error logs: `aarch64-darwin`

rain-bittorrent
<pre>Building subPackage ./internal/trackermanager
Building subPackage ./internal/unchoker
Building subPackage ./internal/urldownloader
Building subPackage ./internal/verifier
Building subPackage ./internal/webseedsource
Building subPackage ./rainrpc
Building subPackage ./torrent
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/cenkalti/rain/v2/internal/addrlist	0.008s
ok  	github.com/cenkalti/rain/v2/internal/bitfield	0.005s
ok  	github.com/cenkalti/rain/v2/internal/blocklist	0.008s
ok  	github.com/cenkalti/rain/v2/internal/blocklist/stree	0.005s
--- FAIL: TestUnencrypted (0.00s)
    conn_test.go:23: listen tcp 0.0.0.0:0: bind: operation not permitted
--- FAIL: TestEncrypted (0.00s)
    conn_test.go:78: listen tcp 0.0.0.0:0: bind: operation not permitted
FAIL
FAIL	github.com/cenkalti/rain/v2/internal/btconn	0.006s
FAIL</pre>
