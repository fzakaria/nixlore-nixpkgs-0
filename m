From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit-agent: init at 0.16.3
Date: Sun, 19 Oct 2025 17:17:35 +0000
Message-ID: <453451.c3419819875@nixpkgs.nixlore.dev>
In-Reply-To: <453451@nixpkgs.nixlore.dev>
References: <453451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453451#issuecomment-3419819875
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453451`
Commit: [`b3048a2b069388a5e3676af6bbf7ebfbfe7c6299`](https://github.com/NixOS/nixpkgs/commit/b3048a2b069388a5e3676af6bbf7ebfbfe7c6299) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3048a2b069388a5e3676af6bbf7ebfbfe7c6299..pull/453451/head))
Merge: [`5ccda366931992f26b7fb03249cf964c0443955f`](https://github.com/NixOS/nixpkgs/commit/5ccda366931992f26b7fb03249cf964c0443955f)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18633456313

---
### `x86_64-linux`

  :x: 1 package failed to build:

- playit-agent

---

Error logs: `x86_64-linux`

playit-agent
<pre>test network::proxy_protocol::test::test_parse_header ... ok
test utils::id_slab::test::test ... ok
2025-10-19T17:10:19.102308Z ERROR playit_agent_core::utils::name_lookup: failed to perform hostname lookup error=Custom { kind: Uncategorized, error: &quot;failed to lookup address information: Temporary failure in name resolution&quot; } name=control.playit.gg:5523
test utils::name_lookup::test::test_lookup ... FAILED

failures:

---- utils::name_lookup::test::test_lookup stdout ----

thread &#x27;utils::name_lookup::test::test_lookup&#x27; panicked at packages/agent_core/src/utils/name_lookup.rs:47:9:
assertion failed: !address_lookup(&quot;control.playit.gg&quot;, 5523).await.is_empty()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    utils::name_lookup::test::test_lookup

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p playit-agent-core --lib`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- playit-agent

---

Error logs: `aarch64-linux`

playit-agent
<pre>test utils::id_slab::test::test ... ok
test test::test ... ok
2025-10-19T17:08:07.279091Z ERROR playit_agent_core::utils::name_lookup: failed to perform hostname lookup error=Custom { kind: Uncategorized, error: &quot;failed to lookup address information: Temporary failure in name resolution&quot; } name=control.playit.gg:5523
test utils::name_lookup::test::test_lookup ... FAILED

failures:

---- utils::name_lookup::test::test_lookup stdout ----

thread &#x27;utils::name_lookup::test::test_lookup&#x27; panicked at packages/agent_core/src/utils/name_lookup.rs:47:9:
assertion failed: !address_lookup(&quot;control.playit.gg&quot;, 5523).await.is_empty()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    utils::name_lookup::test::test_lookup

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p playit-agent-core --lib`</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- playit-agent

---

Error logs: `x86_64-darwin`

playit-agent
<pre>test network::proxy_protocol::test::test_parse_header ... ok
test utils::id_slab::test::test ... ok
2025-10-19T17:17:06.292339Z ERROR playit_agent_core::utils::name_lookup: failed to perform hostname lookup error=Custom { kind: Uncategorized, error: &quot;failed to lookup address information: nodename nor servname provided, or not known&quot; } name=control.playit.gg:5523
test utils::name_lookup::test::test_lookup ... FAILED

failures:

---- utils::name_lookup::test::test_lookup stdout ----

thread &#x27;utils::name_lookup::test::test_lookup&#x27; panicked at packages/agent_core/src/utils/name_lookup.rs:47:9:
assertion failed: !address_lookup(&quot;control.playit.gg&quot;, 5523).await.is_empty()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    utils::name_lookup::test::test_lookup

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s

error: test failed, to rerun pass `-p playit-agent-core --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- playit-agent

---

Error logs: `aarch64-darwin`

playit-agent
<pre>test test::test ... ok
test utils::id_slab::test::test ... ok
2025-10-19T17:09:12.738908Z ERROR playit_agent_core::utils::name_lookup: failed to perform hostname lookup error=Custom { kind: Uncategorized, error: &quot;failed to lookup address information: nodename nor servname provided, or not known&quot; } name=control.playit.gg:5523
test utils::name_lookup::test::test_lookup ... FAILED

failures:

---- utils::name_lookup::test::test_lookup stdout ----

thread &#x27;utils::name_lookup::test::test_lookup&#x27; panicked at packages/agent_core/src/utils/name_lookup.rs:47:9:
assertion failed: !address_lookup(&quot;control.playit.gg&quot;, 5523).await.is_empty()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    utils::name_lookup::test::test_lookup

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p playit-agent-core --lib`</pre>
