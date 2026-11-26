From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: 1.6.1 -> 1.6.2
Date: Thu, 26 Nov 2026 16:40:54 +0000
Message-ID: <593511.c7197960387@nixpkgs.nixlore.dev>
In-Reply-To: <593511@nixpkgs.nixlore.dev>
References: <593511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593511#issuecomment-7197960387
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593511`
Commit: `c11c9a1072a65ea52cee2b118a5f035161f8ee55`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- monocle

---

Error logs: `x86_64-linux`

monocle
<pre>test commands::search_remote::tests::test_remote_filters_serialize_extended_and_generic_filters ... ok
test commands::watch::tests::recorder_finish_without_elements_writes_valid_empty_stream ... ok
test commands::search::tests::test_broker_page_iter_surfaces_http_error ... FAILED
test commands::watch::tests::recorder_flushes_at_boundary_and_finalizes_partial_batch ... ok

failures:

---- commands::search::tests::test_broker_page_iter_surfaces_http_error stdout ----

thread &#x27;commands::search::tests::test_broker_page_iter_surfaces_http_error&#x27; (6257) panicked at /build/monocle-1.6.2-vendor/source-registry-0/bgpkit-broker-0.14.2/src/lib.rs:328:13:
Failed to build HTTP client for broker requests: builder error
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::search::tests::test_broker_page_iter_surfaces_http_error

test result: FAILED. 24 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--bin monocle`</pre>
