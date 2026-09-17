From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shuck: init at 0.2.3
Date: Thu, 17 Sep 2026 15:06:55 +0000
Message-ID: <564243.c5716631128@nixpkgs.nixlore.dev>
In-Reply-To: <564243@nixpkgs.nixlore.dev>
References: <564243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564243#issuecomment-5716631128
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checkPhase seems failed in darwin runner.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564243`
Commit: `580fe27dc9ef9dd1e8308d878ee5403263f3933e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shuck

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shuck

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- shuck

---

shuck
<pre>
---- check_watch_reruns_when_files_change stdout ----

thread &#x27;check_watch_reruns_when_files_change&#x27; (103414) panicked at crates/shuck-cli/tests/integration_test.rs:2322:5:
watch mode did not rerun after file changes
stdout:
watch.sh:2:1: warning[C001] variable `unused` is assigned but never used

stderr:
Starting linter in watch mode...

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    check_watch_reruns_when_files_change

test result: FAILED. 130 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 10.98s

error: test failed, to rerun pass `-p shuck-cli --test integration_test`</pre>
