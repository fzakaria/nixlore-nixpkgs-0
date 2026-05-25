From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.9.1 -> 1.10.0
Date: Mon, 25 May 2026 11:04:23 +0000
Message-ID: <515803.c4533748443@nixpkgs.nixlore.dev>
In-Reply-To: <515803@nixpkgs.nixlore.dev>
References: <515803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515803#issuecomment-4533748443
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515803`
Commit: `6cbad03c7951b8371eb591877751d410175d9bdc`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tlp
- tlp-pd

---

Error logs: `x86_64-linux`

tlp
<pre>Using udevCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kshrmqpwcg23810nm6kir6w22b42k5fw-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/wcnb0yy6zr8knx4s8jbj47a3zpvivxn3-0001-makefile-correctly-sed-paths.patch
patching file Makefile
Hunk #1 FAILED at 57.
1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej</pre>
