From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 19.4.0 -> 19.4.1
Date: Wed, 02 Dec 2026 03:18:08 +0000
Message-ID: <596386.c7333746169@nixpkgs.nixlore.dev>
In-Reply-To: <596386@nixpkgs.nixlore.dev>
References: <596386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596386#issuecomment-7333746169
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596386`
Commit: `205fab955c3752b72c64b604a7ee3c76b9c68d54`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- omp

---

omp
<pre>871 | 		);
872 | 	}
873 | 	const details = errors.map(error =&gt; `- ${error}`).join(&quot;\n&quot;);
874 | 	throw new Error(
                 ^
error: Failed to load pi_natives native addon for linux-x64.

Tried:
- /build/source/packages/natives/native/pi_natives.linux-x64.node: /build/source/packages/natives/native/pi_natives.linux-x64.node: cannot open shared object file: No such file or directory
- /nix/store/bgip03q613kv21hdvc81xgir5w2ldg7b-bun-1.4.4/bin/pi_natives.linux-x64.node: /nix/store/bgip03q613kv21hdvc81xgir5w2ldg7b-bun-1.4.4/bin/pi_natives.linux-x64.node: cannot open shared object file: No such file or directory

If installed via npm/bun, try reinstalling: bun install @oh-my-pi/pi-natives
If developing locally, build with: bun --cwd=packages/natives run build
Explicit targets: bun scripts/bazel-natives.ts &lt;target&gt; --dest packages/natives/native
      at loadNative (/build/source/packages/natives/native/loader-state.js:874:12)
      at /build/source/packages/natives/native/index.js:22:24

Bun v1.4.4 (Linux x64)
error: script &quot;gen:bundle&quot; exited with code 1
error: script &quot;prepack&quot; exited with code 1</pre>
