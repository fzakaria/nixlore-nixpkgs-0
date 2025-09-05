From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: 0.8.0 -> 0.9.0
Date: Fri, 05 Sep 2025 06:41:00 +0000
Message-ID: <440336.c3257244018@nixpkgs.nixlore.dev>
In-Reply-To: <440336@nixpkgs.nixlore.dev>
References: <440336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440336#issuecomment-3257244018
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440336`
Commit: [`504da4e9544b63a6b32bd6a165ba8a57ad911b8c`](https://github.com/NixOS/nixpkgs/commit/504da4e9544b63a6b32bd6a165ba8a57ad911b8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/504da4e9544b63a6b32bd6a165ba8a57ad911b8c..pull/440336/head))
Merge: [`379a17a2ee702d01d9851d86425b27e652beaa75`](https://github.com/NixOS/nixpkgs/commit/379a17a2ee702d01d9851d86425b27e652beaa75)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/17485419413

---
### `x86_64-linux`

  :x: 1 package failed to build:

- monocle

---

Error logs: `x86_64-linux`

monocle
<pre>---- filters::search::tests::test_build_broker_with_filters stdout ----

thread &#x27;filters::search::tests::test_build_broker_with_filters&#x27; panicked at src/filters/search.rs:211:14:
Failed to query first page: NetworkError(reqwest::Error { kind: Request, url: &quot;https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;collector_id=rrc00&amp;project=riperis&amp;data_type=updates&amp;page=1&amp;page_size=1000&quot;, source: hyper_util::client::legacy::Error(Connect, ConnectError(&quot;dns error&quot;, Custom { kind: Uncategorized, error: &quot;failed to lookup address information: Temporary failure in name resolution&quot; })) })

---- filters::search::tests::test_pagination_logic stdout ----
Failed to fetch page 1: NetworkError: error sending request for url (https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;data_type=updates&amp;page=1&amp;page_size=10)

thread &#x27;filters::search::tests::test_pagination_logic&#x27; panicked at src/filters/search.rs:173:9:
Should have found some items
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    filters::search::tests::test_build_broker_with_filters
    filters::search::tests::test_pagination_logic

test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.01s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- monocle

---

Error logs: `aarch64-linux`

monocle
<pre>---- filters::search::tests::test_build_broker_with_filters stdout ----

thread &#x27;filters::search::tests::test_build_broker_with_filters&#x27; panicked at src/filters/search.rs:211:14:
Failed to query first page: NetworkError(reqwest::Error { kind: Request, url: &quot;https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;collector_id=rrc00&amp;project=riperis&amp;data_type=updates&amp;page=1&amp;page_size=1000&quot;, source: hyper_util::client::legacy::Error(Connect, ConnectError(&quot;dns error&quot;, Custom { kind: Uncategorized, error: &quot;failed to lookup address information: Temporary failure in name resolution&quot; })) })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- filters::search::tests::test_pagination_logic stdout ----
Failed to fetch page 1: NetworkError: error sending request for url (https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;data_type=updates&amp;page=1&amp;page_size=10)

thread &#x27;filters::search::tests::test_pagination_logic&#x27; panicked at src/filters/search.rs:173:9:
Should have found some items

failures:
    filters::search::tests::test_build_broker_with_filters
    filters::search::tests::test_pagination_logic

test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.01s

error: test failed, to rerun pass `--lib`</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- monocle

---

Error logs: `x86_64-darwin`

monocle
<pre>---- filters::search::tests::test_pagination_logic stdout ----
Failed to fetch page 1: NetworkError: error sending request for url (https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;data_type=updates&amp;page=1&amp;page_size=10)

thread &#x27;filters::search::tests::test_pagination_logic&#x27; panicked at src/filters/search.rs:173:9:
Should have found some items
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- filters::search::tests::test_build_broker_with_filters stdout ----

thread &#x27;filters::search::tests::test_build_broker_with_filters&#x27; panicked at src/filters/search.rs:211:14:
Failed to query first page: NetworkError(reqwest::Error { kind: Request, url: &quot;https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;collector_id=rrc00&amp;project=riperis&amp;data_type=updates&amp;page=1&amp;page_size=1000&quot;, source: hyper_util::client::legacy::Error(Connect, ConnectError(&quot;dns error&quot;, Custom { kind: Uncategorized, error: &quot;failed to lookup address information: nodename nor servname provided, or not known&quot; })) })

failures:
    filters::search::tests::test_build_broker_with_filters
    filters::search::tests::test_pagination_logic

test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.04s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- monocle

---

Error logs: `aarch64-darwin`

monocle
<pre>---- filters::search::tests::test_build_broker_with_filters stdout ----

thread &#x27;filters::search::tests::test_build_broker_with_filters&#x27; panicked at src/filters/search.rs:211:14:
Failed to query first page: NetworkError(reqwest::Error { kind: Request, url: &quot;https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;collector_id=rrc00&amp;project=riperis&amp;data_type=updates&amp;page=1&amp;page_size=1000&quot;, source: hyper_util::client::legacy::Error(Connect, ConnectError(&quot;dns error&quot;, Custom { kind: Uncategorized, error: &quot;failed to lookup address information: nodename nor servname provided, or not known&quot; })) })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- filters::search::tests::test_pagination_logic stdout ----
Failed to fetch page 1: NetworkError: error sending request for url (https://api.bgpkit.com/v3/broker/search?ts_start=2022-01-01T00:00:00Z&amp;ts_end=2022-01-01T01:00:00Z&amp;data_type=updates&amp;page=1&amp;page_size=10)

thread &#x27;filters::search::tests::test_pagination_logic&#x27; panicked at src/filters/search.rs:173:9:
Should have found some items

failures:
    filters::search::tests::test_build_broker_with_filters
    filters::search::tests::test_pagination_logic

test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.01s

error: test failed, to rerun pass `--lib`</pre>
