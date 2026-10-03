From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: Fix build with GCC 16 by patching libdeflate version
Date: Sat, 03 Oct 2026 22:00:08 +0000
Message-ID: <569964.r5402945948@nixpkgs.nixlore.dev>
In-Reply-To: <569964@nixpkgs.nixlore.dev>
References: <569964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569964#pullrequestreview-5402945948
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569964`
Commit: `2f8e847d935ebfddb6fbe9b3814061ffca969705`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tuliprox

  ✅ 2 packages built:

- trunk
- stalwart-webadmin

---

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 1m 12s
[parse exception: duplicate export name (at 0:23366)]
Fatal: error parsing wasm (try --debug for more info)
2026-10-03T21:53:51.756700Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/vkw6p1xnh7xxyp0byk9888ln68rzqnkq-binaryen-132/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-7ca7451630ae03bd_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-10-03T21:53:51.757413Z ERROR error from build pipeline</pre>

Reviewed-by: ipetkov <ipetkov@users.noreply.github.com>
