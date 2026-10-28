From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arnis: 3.1.0 -> 3.3.0
Date: Wed, 28 Oct 2026 17:24:50 +0000
Message-ID: <578760.c6475884594@nixpkgs.nixlore.dev>
In-Reply-To: <578760@nixpkgs.nixlore.dev>
References: <578760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578760#issuecomment-6475884594
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578760`
Commit: `b3f2c261a41fc40682a07ef656cae41ffca7203b`

---
### `x86_64-linux`

  ✅ 1 package built:

- arnis

---
### `aarch64-linux`

  ✅ 1 package built:

- arnis

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- arnis

---

arnis
<pre>test world_utils::tests::only_an_untouched_template_region_is_removed ... ok
test mapillary::register::tests::golden_registration_matches_the_python_run ... ok

failures:

---- mapillary::fetch::tests::the_run_counts_what_it_asked_of_the_network stdout ----

thread &#x27;mapillary::fetch::tests::the_run_counts_what_it_asked_of_the_network&#x27; (28855467) panicked at src/mapillary/fetch.rs:2397:9:
assertion `left == right` failed: one refused and one served
  left: 1
 right: 2
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    mapillary::fetch::tests::the_run_counts_what_it_asked_of_the_network

test result: FAILED. 1483 passed; 1 failed; 21 ignored; 0 measured; 2 filtered out; finished in 6.42s

error: test failed, to rerun pass `--bin arnis`</pre>
