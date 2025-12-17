From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: Move the library files to the lib output
Date: Wed, 17 Dec 2025 08:19:24 +0000
Message-ID: <471358.c3664185180@nixpkgs.nixlore.dev>
In-Reply-To: <471358@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358#issuecomment-3664185180
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471358`
Commit: [`78c46c19fae88ac5a730a0db86744272148db48b`](https://github.com/NixOS/nixpkgs/commit/78c46c19fae88ac5a730a0db86744272148db48b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78c46c19fae88ac5a730a0db86744272148db48b..pull/471358/head))
Merge: [`9b8050eeb3039b9a2042a9975249c7dd77f620d5`](https://github.com/NixOS/nixpkgs/commit/9b8050eeb3039b9a2042a9975249c7dd77f620d5)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20295865315

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tun2proxy
- tun2proxy.dev
- tun2proxy.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tun2proxy
- tun2proxy.dev
- tun2proxy.lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tun2proxy
- tun2proxy.dev
- tun2proxy.lib

---

Error logs: `x86_64-darwin`

tun2proxy
<pre>running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/bin/udpgw_server.rs (target/x86_64-apple-darwin/release/deps/udpgw_server-0621b58e8db21c33)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests tun2proxy

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;target/x86_64-apple-darwin/release/libtun2proxy.so&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tun2proxy
- tun2proxy.dev
- tun2proxy.lib

---

Error logs: `aarch64-darwin`

tun2proxy
<pre>running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/bin/udpgw_server.rs (target/aarch64-apple-darwin/release/deps/udpgw_server-dd2f17c44d0d8bbb)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests tun2proxy

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;target/aarch64-apple-darwin/release/libtun2proxy.so&#x27;: No such file or directory</pre>
