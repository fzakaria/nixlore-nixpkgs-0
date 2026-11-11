From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.104.5 -> 1.104.6
Date: Wed, 11 Nov 2026 16:58:57 +0000
Message-ID: <586788.c6802004796@nixpkgs.nixlore.dev>
In-Reply-To: <586788@nixpkgs.nixlore.dev>
References: <586788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586788#issuecomment-6802004796
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586788 --additional-package tailscale.passthru.tests`
Commit: `78a4f52e854a80c5943ac6a1caabbd61722ff172`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tailscale.passthru.tests.go-derp
- tailscale.passthru.tests.go-other

  ✅ 18 tests built:

- tailscale.passthru.tests.go-cmd-testwrapper
- tailscale.passthru.tests.go-drive
- tailscale.passthru.tests.go-feature
- tailscale.passthru.tests.go-ipn
- tailscale.passthru.tests.go-k8s-operator
- tailscale.passthru.tests.go-kube
- tailscale.passthru.tests.go-client
- tailscale.passthru.tests.go-control
- tailscale.passthru.tests.go-tsnet
- tailscale.passthru.tests.go-tstest
- tailscale.passthru.tests.go-tsweb
- tailscale.passthru.tests.go-types
- tailscale.passthru.tests.go-util
- tailscale.passthru.tests.go-wgengine
- tailscale.passthru.tests.go-ssh
- tailscale.passthru.tests.go-net
- tailscale.passthru.tests.go-cmd
- tailscale.passthru.tests.headscale

  ✅ 4 packages built:

- tailscale-nginx-auth (tailscale.passthru.tests.tailscale-nginx-auth)
- tailscale-gitops-pusher
- tailscale
- trayscale

---

tailscale.passthru.tests.go-derp
<pre>applying patch /nix/store/my10fq1z8r28w92ab22np7a6j3p8hn1i-a6cffd0a6d11ef8aa3a0ca0ddc15879d0845605d.patch?full_index=1
patching file drive/driveimpl/compositedav/compositedav.go
patching file drive/driveimpl/compositedav/stat_cache.go
patching file drive/driveimpl/compositedav/stat_cache_test.go
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	tailscale.com/derp	0.391s
?   	tailscale.com/derp/derpconst	[no test files]
ok  	tailscale.com/derp/derphttp	0.136s
--- FAIL: TestWriterFloodDoesNotStarveControlFrames (0.00s)
    derpserver_test.go:2339: pong written after packet 9077; want no later than packet 4928 (pong queued at 4896, depth 32)
FAIL
FAIL	tailscale.com/derp/derpserver	0.504s
ok  	tailscale.com/derp/xdp	0.033s
?   	tailscale.com/derp/xdp/headers	[no test files]
FAIL</pre>

tailscale.passthru.tests.go-other
<pre>ok  	tailscale.com/tempfork/acme	3.131s
ok  	tailscale.com/tempfork/heap	0.004s
?   	tailscale.com/tempfork/httprec	[no test files]
?   	tailscale.com/tempfork/pkgdoc	[no test files]
?   	tailscale.com/tempfork/spf13/cobra	[no test files]
ok  	tailscale.com/tempfork/sshtest/ssh	1.502s
ok  	tailscale.com/tka	2.100s
ok  	tailscale.com/tsconsensus	0.012s
?   	tailscale.com/tsconst	[no test files]
?   	tailscale.com/tsconst/wintun	[no test files]
?   	tailscale.com/tsd	[no test files]
ok  	tailscale.com/tstime	0.003s
ok  	tailscale.com/tstime/mono	0.320s
ok  	tailscale.com/tstime/rate	0.046s
ok  	tailscale.com/version	8.306s
ok  	tailscale.com/version/distro	0.003s [no tests to run]
ok  	tailscale.com/version/mkversion	1.168s
?   	tailscale.com/wif	[no test files]
ok  	tailscale.com/words	0.003s
FAIL</pre>
