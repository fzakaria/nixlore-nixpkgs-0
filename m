From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "llama-cpp: 6670 -> 6729"
Date: Fri, 10 Oct 2025 22:59:58 +0000
Message-ID: <450830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450830
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#450798

This bump broke `llama-cpp-vulkan`.

```
Running phase: unpackPhase
unpacking source archive /nix/store/gjrc5vy6q4r0kkslcbvl7cixr1382zy4-source
source root is source
Running phase: patchPhase
applying patch /nix/store/scjhs52g6yvlxh7x30acjjffbrf50skk-disable_bfloat16.patch
patching file ggml/src/ggml-vulkan/CMakeLists.txt
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file ggml/src/ggml-vulkan/CMakeLists.txt.rej
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450830
base-commit: 0eca3a2a5294c91a24a44e98bdf53770712dd526
