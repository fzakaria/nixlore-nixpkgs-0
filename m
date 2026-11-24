From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli-rs: init at 0.3.1
Date: Tue, 24 Nov 2026 08:49:20 +0000
Message-ID: <563557.c7126605643@nixpkgs.nixlore.dev>
In-Reply-To: <563557@nixpkgs.nixlore.dev>
References: <563557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563557#issuecomment-7126605643
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563557`
Commit: `55c6ff692d877cfeb49eb839a77dfbac83b1a8e9`

---
### `x86_64-linux`

  ✅ 1 package built:

- filen-cli-rs

---
### `aarch64-linux`

  ✅ 1 package built:

- filen-cli-rs

---
### `aarch64-darwin` (sandbox=true)

  ❌ 1 package failed to build:

- filen-cli-rs

---

filen-cli-rs
<pre>
---- updater::tests::an_announcements_fetch_from_a_server_that_never_answers_times_out stdout ----

thread &#x27;updater::tests::an_announcements_fetch_from_a_server_that_never_answers_times_out&#x27; (166098) panicked at filen-cli/src/updater.rs:2151:57:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    docs::tests::the_docs_server_answers_requests_until_it_is_stopped
    docs::tests::the_docs_server_keeps_serving_after_it_fails_to_answer_a_request
    docs::tests::the_docs_server_stops_when_asked_to_with_no_request
    updater::tests::a_download_answered_with_an_error_status_fails
    updater::tests::a_download_whose_body_stalls_times_out
    updater::tests::a_successful_download_returns_the_body
    updater::tests::an_announcements_fetch_answered_with_an_error_status_fails
    updater::tests::an_announcements_fetch_from_a_server_that_never_answers_times_out

test result: FAILED. 1206 passed; 8 failed; 3 ignored; 0 measured; 0 filtered out; finished in 2.59s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- filen-cli-rs

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/45352786810) (nixpkgs-review 4.0.0)
