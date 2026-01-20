From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.92.5 -> 1.94.0
Date: Tue, 20 Jan 2026 13:33:55 +0000
Message-ID: <481847.c3772917901@nixpkgs.nixlore.dev>
In-Reply-To: <481847@nixpkgs.nixlore.dev>
References: <481847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481847#issuecomment-3772917901
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481847 --additional-package tailscale.tests`
Commit: `f6d13112f880014830578750c6918e095005688a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tailscale.tests.tests
- tailscale.tests.tests.derper

  :white_check_mark: 6 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth (tailscale.tests.tailscale-nginx-auth)
- tailscale.derper
- tailscale.tests.headscale
- trayscale

---

Error logs: `x86_64-linux`

tailscale.tests.tests
<pre>created by github.com/illarion/gonotify/v3.NewDirWatcher in goroutine 22
	/build/source/vendor/github.com/illarion/gonotify/v3/dirwatcher.go:63 +0x218

goroutine 38 [select (durable), synctest bubble 1]:
github.com/illarion/gonotify/v3.NewDirWatcher.func3()
	/build/source/vendor/github.com/illarion/gonotify/v3/dirwatcher.go:168 +0x145
created by github.com/illarion/gonotify/v3.NewDirWatcher in goroutine 22
	/build/source/vendor/github.com/illarion/gonotify/v3/dirwatcher.go:163 +0x2b3

goroutine 39 [sync.WaitGroup.Wait (durable), synctest bubble 1]:
sync.runtime_SemacquireWaitGroup(0x0?, 0x0?)
	/nix/store/60z37432vmgkg54krwr1z057bqwp7583-go-1.25.5/share/go/src/runtime/sema.go:114 +0x2e
sync.(*WaitGroup).Wait(0xc0003a60f0)
	/nix/store/60z37432vmgkg54krwr1z057bqwp7583-go-1.25.5/share/go/src/sync/waitgroup.go:206 +0x85
github.com/illarion/gonotify/v3.NewDirWatcher.func4()
	/build/source/vendor/github.com/illarion/gonotify/v3/dirwatcher.go:207 +0x29
created by github.com/illarion/gonotify/v3.NewDirWatcher in goroutine 22
	/build/source/vendor/github.com/illarion/gonotify/v3/dirwatcher.go:206 +0x313
FAIL	tailscale.com/net/dns	600.061s
FAIL</pre>
