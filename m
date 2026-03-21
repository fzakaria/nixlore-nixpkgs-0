From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: 1.96.2 -> 1.96.3; trayscale: 0.18.5 -> 0.18.7; treewide: use buildGoModule without 1.26 override
Date: Sat, 21 Mar 2026 17:16:40 +0000
Message-ID: <501921.c4103751842@nixpkgs.nixlore.dev>
In-Reply-To: <501921@nixpkgs.nixlore.dev>
References: <501921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501921#issuecomment-4103751842
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501921`
Commit: `3111c3482bb960b8113d7dcc21cf32d667606306`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- trayscale

  :white_check_mark: 4 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale.derper

---

Error logs: `x86_64-linux`

trayscale
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/trayscale
# gvisor.dev/gvisor/pkg/sync
vendor/gvisor.dev/gvisor/pkg/sync/runtime_constants_go126.go:22:2: WaitReasonSelect redeclared in this block
	vendor/gvisor.dev/gvisor/pkg/sync/runtime_constants_go125.go:22:2: other declaration of WaitReasonSelect
vendor/gvisor.dev/gvisor/pkg/sync/runtime_constants_go126.go:23:2: WaitReasonChanReceive redeclared in this block
	vendor/gvisor.dev/gvisor/pkg/sync/runtime_constants_go125.go:23:2: other declaration of WaitReasonChanReceive
vendor/gvisor.dev/gvisor/pkg/sync/runtime_constants_go126.go:24:2: WaitReasonSemacquire redeclared in this block
	vendor/gvisor.dev/gvisor/pkg/sync/runtime_constants_go125.go:24:2: other declaration of WaitReasonSemacquire
# github.com/diamondburned/gotk4/pkg/glib/v2
cgo-generated-wrappers:7:13: warning: conflicting types for built-in function &#x27;free&#x27;; expected &#x27;void(void *)&#x27; [-Wbuiltin-declaration-mismatch]
cgo-generated-wrappers:1:1: note: &#x27;free&#x27; is declared in header &#x27;&lt;stdlib.h&gt;&#x27;
# github.com/diamondburned/gotk4/pkg/gio/v2
cgo-generated-wrappers:262:13: warning: conflicting types for built-in function &#x27;free&#x27;; expected &#x27;void(void *)&#x27; [-Wbuiltin-declaration-mismatch]
cgo-generated-wrappers:1:1: note: &#x27;free&#x27; is declared in header &#x27;&lt;stdlib.h&gt;&#x27;
# github.com/diamondburned/gotk4/pkg/gtk/v4
cgo-generated-wrappers:578:13: warning: conflicting types for built-in function &#x27;free&#x27;; expected &#x27;void(void *)&#x27; [-Wbuiltin-declaration-mismatch]
cgo-generated-wrappers:1:1: note: &#x27;free&#x27; is declared in header &#x27;&lt;stdlib.h&gt;&#x27;</pre>
