From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: 0.5.0 -> 0.6.1
Date: Tue, 21 Oct 2025 18:28:23 +0000
Message-ID: <454100.c3428680715@nixpkgs.nixlore.dev>
In-Reply-To: <454100@nixpkgs.nixlore.dev>
References: <454100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454100#issuecomment-3428680715
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454100`
Commit: [`13ed58ef3dcfda442bc3aaab78e16db84ec0ec97`](https://github.com/NixOS/nixpkgs/commit/13ed58ef3dcfda442bc3aaab78e16db84ec0ec97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13ed58ef3dcfda442bc3aaab78e16db84ec0ec97..pull/454100/head))
Merge: [`274e40f540ab6d0ef5e0cd6749b1bda38a2a0766`](https://github.com/NixOS/nixpkgs/commit/274e40f540ab6d0ef5e0cd6749b1bda38a2a0766)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18693578190

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gotip

---

Error logs: `x86_64-linux`

gotip
<pre>Building subPackage ./internal/ui
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/lusingander/gotip/internal/parse	0.008s
ok  	github.com/lusingander/gotip/internal/tip	0.002s
ok  	github.com/lusingander/gotip/internal/ui	0.004s
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/hca6yl2840cqyijc0i50c7cy94gkhwld-gotip-0.6.0
shrinking /nix/store/hca6yl2840cqyijc0i50c7cy94gkhwld-gotip-0.6.0/bin/gotip
checking for references to /build/ in /nix/store/hca6yl2840cqyijc0i50c7cy94gkhwld-gotip-0.6.0...
patching script interpreter paths in /nix/store/hca6yl2840cqyijc0i50c7cy94gkhwld-gotip-0.6.0
stripping (with command strip and flags -S -p) in  /nix/store/hca6yl2840cqyijc0i50c7cy94gkhwld-gotip-0.6.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.6.0 in the output of the command /nix/store/hca6yl2840cqyijc0i50c7cy94gkhwld-gotip-0.6.0/bin/gotip --version
gotip 0.5.0</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gotip

---

Error logs: `aarch64-linux`

gotip
<pre>Building subPackage ./internal/ui
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/lusingander/gotip/internal/parse	0.003s
ok  	github.com/lusingander/gotip/internal/tip	0.002s
ok  	github.com/lusingander/gotip/internal/ui	0.003s
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/ggxq5nhaq20zrnssw8g7ksih463z8c0i-gotip-0.6.0
shrinking /nix/store/ggxq5nhaq20zrnssw8g7ksih463z8c0i-gotip-0.6.0/bin/gotip
checking for references to /build/ in /nix/store/ggxq5nhaq20zrnssw8g7ksih463z8c0i-gotip-0.6.0...
patching script interpreter paths in /nix/store/ggxq5nhaq20zrnssw8g7ksih463z8c0i-gotip-0.6.0
stripping (with command strip and flags -S -p) in  /nix/store/ggxq5nhaq20zrnssw8g7ksih463z8c0i-gotip-0.6.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.6.0 in the output of the command /nix/store/ggxq5nhaq20zrnssw8g7ksih463z8c0i-gotip-0.6.0/bin/gotip --version
gotip 0.5.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gotip

---

Error logs: `x86_64-darwin`

gotip
<pre>Building subPackage ./internal/tip
Building subPackage ./internal/ui
buildPhase completed in 42 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/lusingander/gotip/internal/parse	0.314s
ok  	github.com/lusingander/gotip/internal/tip	0.289s
ok  	github.com/lusingander/gotip/internal/ui	0.313s
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6300-2706442670/ in /nix/store/2gfgfnzyg90lb5n82s1ayfmxmnj9y7yw-gotip-0.6.0...
patching script interpreter paths in /nix/store/2gfgfnzyg90lb5n82s1ayfmxmnj9y7yw-gotip-0.6.0
stripping (with command strip and flags -S) in  /nix/store/2gfgfnzyg90lb5n82s1ayfmxmnj9y7yw-gotip-0.6.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.6.0 in the output of the command /nix/store/2gfgfnzyg90lb5n82s1ayfmxmnj9y7yw-gotip-0.6.0/bin/gotip --version
gotip 0.5.0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gotip

---

Error logs: `aarch64-darwin`

gotip
<pre>Building subPackage ./internal/parse
Building subPackage ./internal/tip
Building subPackage ./internal/ui
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/lusingander/gotip/internal/parse	0.012s
ok  	github.com/lusingander/gotip/internal/tip	0.008s
ok  	github.com/lusingander/gotip/internal/ui	0.007s
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6798-2493127056/ in /nix/store/1qpmb26fqsjw3hhndb68130jxrnm75db-gotip-0.6.0...
patching script interpreter paths in /nix/store/1qpmb26fqsjw3hhndb68130jxrnm75db-gotip-0.6.0
stripping (with command strip and flags -S) in  /nix/store/1qpmb26fqsjw3hhndb68130jxrnm75db-gotip-0.6.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.6.0 in the output of the command /nix/store/1qpmb26fqsjw3hhndb68130jxrnm75db-gotip-0.6.0/bin/gotip --version
gotip 0.5.0</pre>
