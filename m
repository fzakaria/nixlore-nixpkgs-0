From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jarl: 0.5.0 -> 0.6.0-unstable-2026-08-30
Date: Sat, 03 Oct 2026 15:58:30 +0000
Message-ID: <561991.c5970826442@nixpkgs.nixlore.dev>
In-Reply-To: <561991@nixpkgs.nixlore.dev>
References: <561991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561991#issuecomment-5970826442
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561991`
Commit: `da385256a3fa07dafa79ca5154f990faf6e94ec7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jarl

---

jarl
<pre>
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/xtask_codegen-61140fc46014a290)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/zed_jarl-98dbfe5ea7fb00cc)

running 1 test
test test::test_github_release_details ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 9 minutes 39 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
install: cannot stat &#x27;rm&#x27;: No such file or directory</pre>
