From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Mon, 13 Apr 2026 10:27:25 +0000
Message-ID: <509509.c4235676152@nixpkgs.nixlore.dev>
In-Reply-To: <509509@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#issuecomment-4235676152
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509509`
Commit: `dbec55fec1a59dedd30506e98bef89367576e869`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mavproxy
- mavproxy.dist

---

Error logs: `x86_64-linux`

mavproxy
<pre>Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/x5i3nh2jw57n3qhsm8gjn8fcgjc213bl-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/windows/returnVersion.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/c43nrqz2w1xcpamckqdm5cj1ws40hinw-remove-future.patch
patching file MAVProxy/modules/lib/rline.py
patch: **** malformed patch at line 13:
</pre>
