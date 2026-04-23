From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalign: 3.4.0 -> 3.5.1
Date: Thu, 23 Apr 2026 02:40:52 +0000
Message-ID: <492312.c4301384517@nixpkgs.nixlore.dev>
In-Reply-To: <492312@nixpkgs.nixlore.dev>
References: <492312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492312#issuecomment-4301384517
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492312`
Commit: `a32c97a59954a377504f0b804cec94fe6693e20f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kalign

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kalign

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- kalign

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- kalign

---

Error logs: `aarch64-darwin`

kalign
<pre>1 warning generated.
[ 60%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/aln_seqseq.c.o
[ 61%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/aln_seqprofile.c.o
2 warnings generated.
[ 62%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/aln_profileprofile.c.o
[ 63%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/aln_refine.c.o
[ 64%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/sp_score.c.o
1 warning generated.
[ 65%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/weave_alignment.c.o
[ 67%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/poar.c.o
[ 68%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/anchor_consistency.c.o
[ 69%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/consensus_msa.c.o
[ 70%] Building C object lib/CMakeFiles/kalign_OBJ.dir/src/ensemble.c.o
[ 70%] Built target kalign_OBJ
make[2]: *** No rule to make target &#x27;/opt/homebrew/opt/libomp/lib/libomp.dylib&#x27;, needed by &#x27;lib/libkalign.3.5.1.dylib&#x27;.  Stop.
make[1]: *** [CMakeFiles/Makefile2:1153: lib/CMakeFiles/kalign.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 71%] Linking C static library libkalign_static.a
[ 71%] Built target kalign_static
make: *** [Makefile:166: all] Error 2</pre>
