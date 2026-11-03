From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tailscale: 1.104.4 -> 1.104.5
Date: Tue, 03 Nov 2026 16:45:37 +0000
Message-ID: <582547.c6609951850@nixpkgs.nixlore.dev>
In-Reply-To: <582547@nixpkgs.nixlore.dev>
References: <582547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582547#issuecomment-6609951850
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582547 --additional-package tailscale.passthru.tests`
Commit: `138beb2723f2881f8556a461112ec72962bb758b`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tailscale.passthru.tests.go-drive
- tailscale.passthru.tests.go-ssh

  ✅ 18 tests built:

- tailscale.passthru.tests.go-cmd
- tailscale.passthru.tests.go-cmd-testwrapper
- tailscale.passthru.tests.go-client
- tailscale.passthru.tests.go-control
- tailscale.passthru.tests.go-derp
- tailscale.passthru.tests.go-feature
- tailscale.passthru.tests.go-ipn
- tailscale.passthru.tests.go-k8s-operator
- tailscale.passthru.tests.go-kube
- tailscale.passthru.tests.go-net
- tailscale.passthru.tests.go-other
- tailscale.passthru.tests.go-tsnet
- tailscale.passthru.tests.go-tstest
- tailscale.passthru.tests.go-tsweb
- tailscale.passthru.tests.go-types
- tailscale.passthru.tests.go-util
- tailscale.passthru.tests.go-wgengine
- tailscale.passthru.tests.headscale

  ✅ 4 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth (tailscale.passthru.tests.tailscale-nginx-auth)
- tailscale
- trayscale

---

tailscale.passthru.tests.go-drive
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	tailscale.com/drive	0.031s
ok  	tailscale.com/drive/driveimpl	6.628s
2026/11/03 16:31:35 statcache.set error: XML syntax error on line 1: attribute name without = in element
--- FAIL: TestUnicodeNormalizationInsensitivity (3.25s)
    resource.go:61: goroutine diff (-start +end):
        - goroutine profile: total 2
        + goroutine profile: total 4

        + 2 @ 0x49020a 0x468977 0x7204c5 0x496f21
        + #	0x7204c4	github.com/jellydator/ttlcache/v3.(*Cache[...]).Start+0x1c4	/build/source/vendor/github.com/jellydator/ttlcache/v3/cache.go:701
    resource.go:65: goroutine count: expected 2, got 4
FAIL
FAIL	tailscale.com/drive/driveimpl/compositedav	3.809s
ok  	tailscale.com/drive/driveimpl/dirfs	0.047s
ok  	tailscale.com/drive/driveimpl/shared	0.022s
FAIL</pre>

tailscale.passthru.tests.go-ssh
<pre>2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2000/01/01 00:00:00 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2000/01/01 00:00:00 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2000/01/01 00:00:00 error calling getent for user &quot;nixbld&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
2026/11/03 16:34:46 error calling getent for user &quot;1000&quot;: exec: &quot;getent&quot;: executable file not found in $PATH
FAIL
FAIL	tailscale.com/ssh/tailssh	100.969s
FAIL</pre>
