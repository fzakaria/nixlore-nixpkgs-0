From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octotype: init at 0.8.0
Date: Wed, 12 Nov 2025 06:59:03 +0000
Message-ID: <456312.c3520341685@nixpkgs.nixlore.dev>
In-Reply-To: <456312@nixpkgs.nixlore.dev>
References: <456312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456312#issuecomment-3520341685
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#456312](https://github.com/NixOS/nixpkgs/pull/456312)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456312`
Commit: [`6305caae335acb1e7466205aadb53bb9d6bceabd`](https://github.com/NixOS/nixpkgs/commit/6305caae335acb1e7466205aadb53bb9d6bceabd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6305caae335acb1e7466205aadb53bb9d6bceabd..pull/456312/head))
Merge: [`16762c9ce2ca33919d22d89a99c5dc19193941ba`](https://github.com/NixOS/nixpkgs/commit/16762c9ce2ca33919d22d89a99c5dc19193941ba)

Logs: https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/19288998882

---
### `x86_64-linux`

  :x: 1 package failed to build:

- octotype

---

Error logs: `x86_64-linux`

octotype
<pre>   Compiling rand v0.9.2
   Compiling directories v6.0.0
   Compiling ansi_colours v1.2.3
   Compiling octotype v0.8.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 1m 02s
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/octotype-265adfafe92a1173)

running 3 tests
test config::mode::test::parse_official_modes ... ok
test config::source::test::parse_official_sources ... ok
test config::theme::test::parse_official_themes ... ok

test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 1 minutes 2 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
install: cannot stat &#x27;modes/wordcount.toml&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- octotype

---

Error logs: `aarch64-linux`

octotype
<pre>   Compiling rand v0.9.2
   Compiling ansi_colours v1.2.3
   Compiling directories v6.0.0
   Compiling octotype v0.8.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 42.35s
     Running unittests src/main.rs (target/aarch64-unknown-linux-gnu/release/deps/octotype-b5d48ee92ad2d7b5)

running 3 tests
test config::mode::test::parse_official_modes ... ok
test config::source::test::parse_official_sources ... ok
test config::theme::test::parse_official_themes ... ok

test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 42 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
install: cannot stat &#x27;modes/wordcount.toml&#x27;: No such file or directory</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
