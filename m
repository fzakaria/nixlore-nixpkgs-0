From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zig_0_12: drop
Date: Mon, 18 Aug 2025 06:10:08 +0000
Message-ID: <434644.c3195256737@nixpkgs.nixlore.dev>
In-Reply-To: <434644@nixpkgs.nixlore.dev>
References: <434644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434644#issuecomment-3195256737
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434644`
Commit: `ba90f3c54c63b5c4232644ba6e7564a6021d4237`

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- dt

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-linux`

dt
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0yi5yn0nwav7x6ywg6z4qai9jn7mkyp9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -Dcpu=baseline --release=safe
thread 231 panic: reached unreachable code
Panicked during a panic. Aborting.
error: the following build command crashed:
/build/source/.zig-cache/o/972c7c6d83cfffe63a9a2c3d9c89a952/build /nix/store/zzvvbvs14dqh0vfbz9lrdmvyj3b4kqmj-zig-0.13.0/bin/zig /build/source /build/source/.zig-cache /build/tmp.lfMzpQKLKc --seed 0x8e21abc6 -Zece92b047a8bc3c0 -Dcpu=baseline --release=safe --verbose</pre>
