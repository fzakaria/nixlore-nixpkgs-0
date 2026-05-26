From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.60.6 -> 0.64.0
Date: Tue, 26 May 2026 22:22:26 +0000
Message-ID: <523264.c4549525629@nixpkgs.nixlore.dev>
In-Reply-To: <523264@nixpkgs.nixlore.dev>
References: <523264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523264#issuecomment-4549525629
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523264`
Commit: `5d9ed4f6018aae1b3775da65a814974f63476c3d`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pony-corral

  :white_check_mark: 1 package built:

- ponyc

---

pony-corral
<pre>Building ../json -&gt; /build/source/corral/json
Building format -&gt; /nix/store/s4cjrr6aqax2aph756zh3pqn24jhf854-ponyc-0.63.4/lib/pony/0.63.4/packages/format
Building ../semver/utils -&gt; /build/source/corral/semver/utils
Building ../util -&gt; /build/source/corral/util
Building ../vcs -&gt; /build/source/corral/vcs
Building debug -&gt; /nix/store/s4cjrr6aqax2aph756zh3pqn24jhf854-ponyc-0.63.4/lib/pony/0.63.4/packages/debug
Building ../semver/range -&gt; /build/source/corral/semver/range
Building ../version -&gt; /build/source/corral/semver/version
Building ../semver/solver -&gt; /build/source/corral/semver/solver
Building ../archive -&gt; /build/source/corral/archive
Building ../mort -&gt; /build/source/corral/mort
Error:
/build/source/corral/semver/version/compare_versions.pony:32:5: match is exhaustive, the else clause is unreachable
    match (p1, p2)
    ^
    Info:
    /build/source/corral/semver/version/compare_versions.pony:38:7: unreachable code
          Equal // should never get here but compiler complains without it
          ^
make: *** [Makefile:76: build/release/corral] Error 255</pre>
