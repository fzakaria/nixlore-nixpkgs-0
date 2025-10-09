From: "rafameou" <rafameou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gforth: 0.7.9_20230518 -> 0.7.9_20251001
Date: Thu, 09 Oct 2025 10:15:45 +0000
Message-ID: <449792.c3385162927@nixpkgs.nixlore.dev>
In-Reply-To: <449792@nixpkgs.nixlore.dev>
References: <449792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449792#issuecomment-3385162927
X-GitHub-Login: rafameou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449792`
Commit: `beb64abf845072da35b44ce8e100ce555c72ab65`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gbforth

  :white_check_mark: 1 package built:

- gforth

---

Error logs: `x86_64-linux`

gbforth
<pre>no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/a710vj7vjfwdvsysi75b2pdg13dc1v9g-gbforth-unstable-2025-10-08
checking for references to /build/ in /nix/store/a710vj7vjfwdvsysi75b2pdg13dc1v9g-gbforth-unstable-2025-10-08...
patching script interpreter paths in /nix/store/a710vj7vjfwdvsysi75b2pdg13dc1v9g-gbforth-unstable-2025-10-08
stripping (with command strip and flags -S -p) in  /nix/store/a710vj7vjfwdvsysi75b2pdg13dc1v9g-gbforth-unstable-2025-10-08/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }

*the terminal*:0:-93824993040831: error: No such file or directory
&gt;&gt;&gt;&lt;&lt;&lt;
Backtrace:
/nix/store/v140psy3wzih5cn77a2ssn07jwwsv61m-gforth-0.7.9_20251001/share/gforth/0.7.9_20251001/mkdir.fs:53:41:  0 $7FFFF7453218 perform
/nix/store/v140psy3wzih5cn77a2ssn07jwwsv61m-gforth-0.7.9_20251001/share/gforth/0.7.9_20251001/libcc.fs:1167:26:  1 $7FFFF7470270 mkdir-parents
/nix/store/v140psy3wzih5cn77a2ssn07jwwsv61m-gforth-0.7.9_20251001/share/gforth/0.7.9_20251001/libcc.fs:1227:5:  2 $7FFFF74706D0 init-libcc
/nix/store/v140psy3wzih5cn77a2ssn07jwwsv61m-gforth-0.7.9_20251001/share/gforth/0.7.9_20251001/unix/libc.fs:175:12:  3 $7FFFF749EAF0
/nix/store/v140psy3wzih5cn77a2ssn07jwwsv61m-gforth-0.7.9_20251001/share/gforth/0.7.9_20251001/unix/pthread.fs:483:18:  4 $7FFFF74A13A0 </pre>
