From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mruby: 3.3.0 -> 3.4.0
Date: Fri, 08 May 2026 23:38:05 +0000
Message-ID: <501432.c4410602109@nixpkgs.nixlore.dev>
In-Reply-To: <501432@nixpkgs.nixlore.dev>
References: <501432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501432#issuecomment-4410602109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501432`
Commit: `a448dadb9d737d9deabe91788ad900685b01ef07`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mruby

---
### `aarch64-linux`

  :x: 1 package failed to build:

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

Error logs: `aarch64-linux`

mruby
<pre>Skip: Method#source_location (mrbgems: mruby-method)
Skip: UnboundMethod#source_location (mrbgems: mruby-method)
Skip: Binding#source_location (mrbgems: mruby-binding)
Skip: GC in rescue =&gt; backtrace isn&#x27;t available (core)
Skip: Method call in rescue =&gt; backtrace isn&#x27;t available (core)
  Total: 1633
     OK: 1618
     KO: 6
  Crash: 0
Warning: 0
   Skip: 9
   Time: 0.07 seconds
rake aborted!
Command failed with status (1): [build/host/bin/mrbtest]
/build/source/lib/mruby/build.rb:470:in &#x27;MRuby::Build#run_test&#x27;
/build/source/tasks/test.rake:67:in &#x27;block (2 levels) in &lt;top (required)&gt;&#x27;
/build/source/tasks/test.rake:3:in &#x27;block in &lt;top (required)&gt;&#x27;
Tasks: TOP =&gt; test:run =&gt; test:run:lib:host
(See full trace by running task with --trace)
make: *** [Makefile:19: test] Error 1</pre>

---

Error logs: `x86_64-darwin`

mruby
<pre>Skip: Method#source_location (mrbgems: mruby-method)
Skip: UnboundMethod#source_location (mrbgems: mruby-method)
Skip: Binding#source_location (mrbgems: mruby-binding)
Skip: GC in rescue =&gt; backtrace isn&#x27;t available (core)
Skip: Method call in rescue =&gt; backtrace isn&#x27;t available (core)
  Total: 1633
     OK: 1617
     KO: 0
  Crash: 7
Warning: 0
   Skip: 9
   Time: 0.13 seconds
rake aborted!
Command failed with status (1): [build/host/bin/mrbtest]
/nix/var/nix/builds/nix-66748-1362871010/source/lib/mruby/build.rb:470:in &#x27;MRuby::Build#run_test&#x27;
/nix/var/nix/builds/nix-66748-1362871010/source/tasks/test.rake:67:in &#x27;block (2 levels) in &lt;top (required)&gt;&#x27;
/nix/var/nix/builds/nix-66748-1362871010/source/tasks/test.rake:3:in &#x27;block in &lt;top (required)&gt;&#x27;
Tasks: TOP =&gt; test:run =&gt; test:run:lib:host
(See full trace by running task with --trace)
make: *** [Makefile:19: test] Error 1</pre>

---

Error logs: `aarch64-darwin`

mruby
<pre>Skip: Method#source_location (mrbgems: mruby-method)
Skip: UnboundMethod#source_location (mrbgems: mruby-method)
Skip: Binding#source_location (mrbgems: mruby-binding)
Skip: GC in rescue =&gt; backtrace isn&#x27;t available (core)
Skip: Method call in rescue =&gt; backtrace isn&#x27;t available (core)
  Total: 1633
     OK: 1617
     KO: 0
  Crash: 7
Warning: 0
   Skip: 9
   Time: 0.04 seconds
rake aborted!
Command failed with status (1): [build/host/bin/mrbtest]
/nix/var/nix/builds/nix-66610-3703389068/source/lib/mruby/build.rb:470:in &#x27;MRuby::Build#run_test&#x27;
/nix/var/nix/builds/nix-66610-3703389068/source/tasks/test.rake:67:in &#x27;block (2 levels) in &lt;top (required)&gt;&#x27;
/nix/var/nix/builds/nix-66610-3703389068/source/tasks/test.rake:3:in &#x27;block in &lt;top (required)&gt;&#x27;
Tasks: TOP =&gt; test:run =&gt; test:run:lib:host
(See full trace by running task with --trace)
make: *** [Makefile:19: test] Error 1</pre>
