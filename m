From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Tue, 07 Oct 2025 23:55:44 +0000
Message-ID: <442965.c3379065964@nixpkgs.nixlore.dev>
In-Reply-To: <442965@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#issuecomment-3379065964
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442965 --package tailscale --package nixosTests.traefik`
Commit: `87175fde5623f82474cfe70a9572c5669eb2f41e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tailscale
- tailscale.derper (tailscale.derper.derper)

  :white_check_mark: 1 test built:

- nixosTests.traefik

---

Error logs: `x86_64-linux`

tailscale
<pre>ok  	tailscale.com/tempfork/gliderlabs/ssh	0.003s
ok  	tailscale.com/tempfork/heap	0.004s
ok  	tailscale.com/tempfork/sshtest/ssh	0.430s
ok  	tailscale.com/tka	0.527s
ok  	tailscale.com/tsconsensus	0.013s
ok  	tailscale.com/tsnet	0.007s [no tests to run]
ok  	tailscale.com/tstest	0.016s
--- FAIL: TestInQemu (0.00s)
    --- FAIL: TestInQemu/386 (0.02s)
        qemu_test.go:65: failed: # tailscale.com/tstest/archtest
            default PIE binary requires external (cgo) linking, but cgo is not enabled
            FAIL	tailscale.com/tstest/archtest [setup failed]
            FAIL
        qemu_test.go:69: output didn&#x27;t contain &quot;I am linux/386&quot;: # tailscale.com/tstest/archtest
            default PIE binary requires external (cgo) linking, but cgo is not enabled
            FAIL	tailscale.com/tstest/archtest [setup failed]
            FAIL
FAIL
FAIL	tailscale.com/tstest/archtest	0.024s
FAIL</pre>
