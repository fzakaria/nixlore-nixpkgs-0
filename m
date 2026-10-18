From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: add crystal 1_22
Date: Sun, 18 Oct 2026 00:45:48 +0000
Message-ID: <575447.c6243871422@nixpkgs.nixlore.dev>
In-Reply-To: <575447@nixpkgs.nixlore.dev>
References: <575447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575447#issuecomment-6243871422
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575447`
Commit: `098f4c9c092888a98645d07ffff9d749315c2d37`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

  :white_check_mark: 1 package built:

- crystal

---

Error logs: `x86_64-linux`

crystalline
<pre>Showing last frame. Use --error-trace for full trace.

In /nix/store/radb8nkbvlq7b8q6pj8yf30f2rmara2z-crystal-1.22.0-lib/crystal/compiler/crystal/compiler.cr:18:34

 18 | def self.new(message, exit : Command::Exit)
                                   ^------------
Error: undefined constant Command::Exit
[1/14] Parse
[1/14] Parse
[2/14] Semantic (top level)
[2/14] Semantic (top level)
[3/14] Semantic (new)
[3/14] Semantic (new)
[4/14] Semantic (type declarations)
[4/14] Semantic (type declarations)
[5/14] Semantic (abstract def check)
[5/14] Semantic (abstract def check)
[6/14] Semantic (restrictions augmenter)
[6/14] Semantic (restrictions augmenter)
[7/14] Semantic (ivars initializers)     </pre>

lucky-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1
shrinking /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/.lucky-wrapped
checking for references to /build/ in /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1...
patching script interpreter paths in /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1
stripping (with command strip and flags -S -p) in /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Unhandled exception: Regex JIT compile error: 0 (ArgumentError)
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;??&#x27;
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;??&#x27;
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;??&#x27;
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;??&#x27;
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;??&#x27;
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;??&#x27;
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;main&#x27;
  from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 in &#x27;??&#x27;
  from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 in &#x27;__libc_start_main&#x27;
  from /nix/store/7b3nm9z917qlmyw8ps92x5x0l93w6rjz-lucky-cli-1.4.1/bin/lucky in &#x27;_start&#x27;
  from ???</pre>

shards
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0
shrinking /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards
checking for references to /build/ in /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0...
gzipping man pages under /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/share/man/
patching script interpreter paths in /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0
stripping (with command strip and flags -S -p) in /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Unhandled exception: Regex JIT compile error: 0 (ArgumentError)
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;??&#x27;
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;??&#x27;
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;??&#x27;
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;??&#x27;
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;??&#x27;
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;??&#x27;
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;main&#x27;
  from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 in &#x27;??&#x27;
  from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 in &#x27;__libc_start_main&#x27;
  from /nix/store/jlzc0p518y64138242qf3ni2n5mmyw7r-shards-0.20.0/bin/shards in &#x27;_start&#x27;
  from ???</pre>
