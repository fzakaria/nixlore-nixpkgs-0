From: "rafameou" <rafameou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gforth: 0.7.9_20230518 -> 0.7.9_20251001
Date: Wed, 08 Oct 2025 16:21:00 +0000
Message-ID: <449792.c3382315695@nixpkgs.nixlore.dev>
In-Reply-To: <449792@nixpkgs.nixlore.dev>
References: <449792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449792#issuecomment-3382315695
X-GitHub-Login: rafameou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449792`
Commit: `98665b54a1242031795530ea9a83e70602304d59`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gbforth

  :white_check_mark: 1 package built:

- gforth

---

Error logs: `x86_64-linux`

gbforth
<pre>checking for references to /build/ in /nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02...
patching script interpreter paths in /nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02
stripping (with command strip and flags -S -p) in  /nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }

/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/src/compiler/xname.fs:42:15: warning: obsolescent access method
/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/src/compiler/xname.fs:74:20: warning: name&gt;int is obsolete
/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/src/user.fs:13:18: warning: name&gt;int is obsolete
/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/lib/core.fs:570:26: warning: redefined [char]
/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/lib/core.fs:564:4: warning: original location
/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/lib/core.fs:583:22: warning: redefined s&quot;
/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/lib/core.fs:578:4: warning: original location
in file included from *args*:1:1:
in file included from /nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/gbforth.fs:106:3:
in file included from /nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/lib/core.fs:592:9:
/nix/store/iacj3w92k5v84lwqqmknmv9kfwivnnbv-gbforth-unstable-2023-03-02/share/gbforth/lib/core/counted-loops.fs:17:24: error: Undefined word
variable leave-count 0 &gt;&gt;&gt;leave-sp&lt;&lt;&lt; !
Backtrace:
/nix/store/5m8b2wrqxqg9246aaa05g45fnhnb64qd-gforth-0.7.9_20251001/share/gforth/0.7.9_20251001/kernel/recognizer.fs:121:35:  0 $7FFFF7413208 throw </pre>
