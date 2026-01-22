From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.040 -> 5.044
Date: Thu, 22 Jan 2026 12:16:18 +0000
Message-ID: <482634.c3784087435@nixpkgs.nixlore.dev>
In-Reply-To: <482634@nixpkgs.nixlore.dev>
References: <482634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482634#issuecomment-3784087435
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482634`
Commit: `4b527ab9b7e5bac6965f18d4bafebdcdd5180921`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- fusesoc
- fusesoc.dist
- hal-hardware-analyzer
- librelane
- librelane.dist
- veridian
- verilator

---

Error logs: `x86_64-linux`

verilator
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/mmnq52ximkjm8vjr4bhn5vpbkb94nhdd-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/p6dmba129kdk77irqnkjnwblpxq78hwb-clang-V3hash-overload-fix.patch
patching file docs/CONTRIBUTORS
Hunk #1 FAILED at 38.
Hunk #2 FAILED at 144.
2 out of 2 hunks FAILED -- saving rejects to file docs/CONTRIBUTORS.rej
patching file src/V3Hash.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/V3Hash.h.rej
patching file src/V3OrderMoveGraph.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/V3OrderMoveGraph.h.rej</pre>
