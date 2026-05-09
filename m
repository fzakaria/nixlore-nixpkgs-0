From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mruby: 3.3.0 -> 4.0.0
Date: Sat, 09 May 2026 23:07:53 +0000
Message-ID: <512395.c4413914816@nixpkgs.nixlore.dev>
In-Reply-To: <512395@nixpkgs.nixlore.dev>
References: <512395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512395#issuecomment-4413914816
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512395`
Commit: `1cc57c21ac411fc479afa2a5161cacaebd5c3003`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mruby

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mruby

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mruby

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mruby

---

Error logs: `x86_64-darwin`

mruby
<pre>Skip: UnboundMethod#source_location (mrbgems: mruby-method)
Skip: Binding#source_location (mrbgems: mruby-binding)
Skip: Binding#source_location after Proc#binding (mrbgems: mruby-proc-binding)
Skip: GC in rescue =&gt; backtrace isn&#x27;t available (core)
Skip: Method call in rescue =&gt; backtrace isn&#x27;t available (core)
  Total: 1686
     OK: 1669
     KO: 0
  Crash: 7
Warning: 0
   Skip: 10
   Time: 1.22 seconds
rake aborted!
Command failed with status (1): [build/host/bin/mrbtest]
/nix/var/nix/builds/nix-69122-1795289633/source/lib/mruby/build.rb:458:in &#x27;MRuby::Build#run_test&#x27;
/nix/var/nix/builds/nix-69122-1795289633/source/tasks/test.rake:67:in &#x27;block (2 levels) in &lt;top (required)&gt;&#x27;
/nix/var/nix/builds/nix-69122-1795289633/source/tasks/test.rake:3:in &#x27;block in &lt;top (required)&gt;&#x27;
Tasks: TOP =&gt; test:run =&gt; test:run:lib:host
(See full trace by running task with --trace)
make: *** [Makefile:30: test] Error 1</pre>

---

Error logs: `aarch64-darwin`

mruby
<pre>Skip: UnboundMethod#source_location (mrbgems: mruby-method)
Skip: Binding#source_location (mrbgems: mruby-binding)
Skip: Binding#source_location after Proc#binding (mrbgems: mruby-proc-binding)
Skip: GC in rescue =&gt; backtrace isn&#x27;t available (core)
Skip: Method call in rescue =&gt; backtrace isn&#x27;t available (core)
  Total: 1686
     OK: 1669
     KO: 0
  Crash: 7
Warning: 0
   Skip: 10
   Time: 0.68 seconds
rake aborted!
Command failed with status (1): [build/host/bin/mrbtest]
/nix/var/nix/builds/nix-69170-3082158507/source/lib/mruby/build.rb:458:in &#x27;MRuby::Build#run_test&#x27;
/nix/var/nix/builds/nix-69170-3082158507/source/tasks/test.rake:67:in &#x27;block (2 levels) in &lt;top (required)&gt;&#x27;
/nix/var/nix/builds/nix-69170-3082158507/source/tasks/test.rake:3:in &#x27;block in &lt;top (required)&gt;&#x27;
Tasks: TOP =&gt; test:run =&gt; test:run:lib:host
(See full trace by running task with --trace)
make: *** [Makefile:30: test] Error 1</pre>
