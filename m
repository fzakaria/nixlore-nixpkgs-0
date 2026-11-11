From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frp: Security fix for CVE-2026-110619
Date: Wed, 11 Nov 2026 14:49:29 +0000
Message-ID: <576034.c6799004337@nixpkgs.nixlore.dev>
In-Reply-To: <576034@nixpkgs.nixlore.dev>
References: <576034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576034#issuecomment-6799004337
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576034`
Commit: `9c064c92e1517c6d9de82739ba91c4968737908c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- frp

---

frp
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/hpkrw3dnywmqy1v8a5ya0n8g36rwdb7i-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/z0gxvwd4g96m35hbs2y1p58qw3rf8c2p-apply-middleware-pprof-path.patch
patching file client/api_router.go
patching file pkg/util/http/server.go
Hunk #1 FAILED at 71.
Hunk #2 succeeded at 130 (offset 9 lines).
1 out of 2 hunks FAILED -- saving rejects to file pkg/util/http/server.go.rej
patching file server/api_router.go</pre>
