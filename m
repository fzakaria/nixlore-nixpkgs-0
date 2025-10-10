From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mruby: apply patch for CVE-2025-7207
Date: Fri, 10 Oct 2025 22:17:41 +0000
Message-ID: <450791.c3392471123@nixpkgs.nixlore.dev>
In-Reply-To: <450791@nixpkgs.nixlore.dev>
References: <450791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450791#issuecomment-3392471123
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450791`
Commit: [`4d9e5f64b7a7a56aa3092f960b3c459cc71db1e0`](https://github.com/NixOS/nixpkgs/commit/4d9e5f64b7a7a56aa3092f960b3c459cc71db1e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d9e5f64b7a7a56aa3092f960b3c459cc71db1e0..pull/450791/head))
Merge: [`745f5f11b19c492f6796d8f76d0a7907d0fa3883`](https://github.com/NixOS/nixpkgs/commit/745f5f11b19c492f6796d8f76d0a7907d0fa3883)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18419405462

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mruby

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mruby

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mruby

---

Error logs: `x86_64-darwin`

mruby
<pre>Skip: UnboundMethod#source_location (mrbgems: mruby-method)
Skip: Binding#source_location (mrbgems: mruby-binding)
Skip: GC in rescue =&gt; backtrace isn&#x27;t available (core)
Skip: Method call in rescue =&gt; backtrace isn&#x27;t available (core)
  Total: 1606
     OK: 1589
     KO: 0
  Crash: 7
Warning: 0
   Skip: 10
   Time: 0.47 seconds
rake aborted!
Command failed with status (1): [build/host/bin/mrbtest]
/nix/build/nix-11961-2588909402/source/lib/mruby/build.rb:460:in `run_test&#x27;
/nix/build/nix-11961-2588909402/source/tasks/test.rake:52:in `block (2 levels) in &lt;top (required)&gt;&#x27;
/nix/build/nix-11961-2588909402/source/tasks/test.rake:3:in `block in &lt;top (required)&gt;&#x27;
/nix/store/9lhv6l6xjblm09pcsjgnb16rgp3yb5aq-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `&lt;top (required)&gt;&#x27;
Tasks: TOP =&gt; test:run =&gt; test:run:lib:host
(See full trace by running task with --trace)
make: *** [Makefile:10: test] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mruby

---

Error logs: `aarch64-darwin`

mruby
<pre>Skip: UnboundMethod#source_location (mrbgems: mruby-method)
Skip: Binding#source_location (mrbgems: mruby-binding)
Skip: GC in rescue =&gt; backtrace isn&#x27;t available (core)
Skip: Method call in rescue =&gt; backtrace isn&#x27;t available (core)
  Total: 1606
     OK: 1589
     KO: 0
  Crash: 7
Warning: 0
   Skip: 10
   Time: 0.05 seconds
rake aborted!
Command failed with status (1): [build/host/bin/mrbtest]
/nix/build/nix-14582-2474281768/source/lib/mruby/build.rb:460:in `run_test&#x27;
/nix/build/nix-14582-2474281768/source/tasks/test.rake:52:in `block (2 levels) in &lt;top (required)&gt;&#x27;
/nix/build/nix-14582-2474281768/source/tasks/test.rake:3:in `block in &lt;top (required)&gt;&#x27;
/nix/store/0ka469krrl6vqmkg7bhwx2kiizkqj6lg-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `&lt;top (required)&gt;&#x27;
Tasks: TOP =&gt; test:run =&gt; test:run:lib:host
(See full trace by running task with --trace)
make: *** [Makefile:10: test] Error 1</pre>
