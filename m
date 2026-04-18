From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: unstable-2023-06-14 -> unstable-2025-10-01
Date: Sat, 18 Apr 2026 16:03:02 +0000
Message-ID: <502285.c4274061031@nixpkgs.nixlore.dev>
In-Reply-To: <502285@nixpkgs.nixlore.dev>
References: <502285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502285#issuecomment-4274061031
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502285`
Commit: `c296cf24328af56617fcbee09fdfa69a14efd853`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rc
- rc.man

---

Error logs: `x86_64-linux`

rc
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/m1kxrhg1hr7z9f3qsp7abnqxhlyi44jy-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/l5vb4w01aqy0zyn1rgd76xi31vhx0gx4-2bab312ea11cb77d2654a731357842971c0b5d18.patch
patching file rc.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file rc.h.rej</pre>
