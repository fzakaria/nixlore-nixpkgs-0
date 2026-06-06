From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: Fix on Darwin
Date: Sat, 06 Jun 2026 19:43:06 +0000
Message-ID: <524614.c4640174424@nixpkgs.nixlore.dev>
In-Reply-To: <524614@nixpkgs.nixlore.dev>
References: <524614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524614#issuecomment-4640174424
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524614`
Commit: `2c2e2505b9ce98b91b8c0afd2028748a115a5749`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- banjorecomp
- directx-shader-compiler
- directx-shader-compiler.dev
- hyperspeedcube
- mariokart64recomp
- rbdoom-3-bfg
- rgp
- sdl3-shadercross
- sdl3-shadercross.dev
- sdl3-shadercross.lib
- starfox64recomp
- zelda64recomp

---

Error logs: `x86_64-linux`

directx-shader-compiler
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/3imdb423if83fviipx8jqij90zb5pbm9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/fq1vzr6k6pwzbd4m8wx2f8p5mz95b3kj-bacbfaa6600f602df5cc33632c2b08d1404c0319.diff
patching file include/llvm/ADT/StringRef.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file include/llvm/ADT/StringRef.h.rej</pre>
