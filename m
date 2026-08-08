From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: 0.9.1 -> 0.9.5
Date: Sat, 08 Aug 2026 21:31:10 +0000
Message-ID: <550429.c5228265467@nixpkgs.nixlore.dev>
In-Reply-To: <550429@nixpkgs.nixlore.dev>
References: <550429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550429#issuecomment-5228265467
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550429`
Commit: `de7dbf3ba0aa2fda31d426d440a841b232534723`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- handy
- tests.config-nix-unit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- handy

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- handy

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

handy
<pre>    llm_client::tests::decode_error_does_not_echo_response_values
    llm_client::tests::raw_error_url_is_not_reintroduced_without_a_source
    managers::model::download::tests::http_416_short_of_expected_size_clears_partial
    managers::model::download::tests::http_416_with_hash_finalizes_complete_partial
    managers::model::download::tests::http_416_with_wrong_hash_clears_partial
    managers::model::download::tests::http_416_without_trust_signals_clears_partial
    managers::model::download::tests::http_body_exceeding_expected_size_aborts_and_clears
    managers::model::download::tests::http_cancel_during_stalled_body_keeps_partial
    managers::model::download::tests::http_cancel_while_awaiting_headers
    managers::model::download::tests::http_conflicting_content_length_rejected_before_writing
    managers::model::download::tests::http_fresh_download_completes_and_verifies
    managers::model::download::tests::http_oversized_partial_restarts_clean
    managers::model::download::tests::http_range_ignored_200_restarts_from_zero
    managers::model::download::tests::http_resume_appends_with_valid_content_range
    managers::model::download::tests::http_wrong_content_range_discards_partial
    managers::model::download::tests::http_wrong_hash_after_download_clears_partial

test result: FAILED. 159 passed; 16 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.03s

error: test failed, to rerun pass `--lib`</pre>

----

I also get
```
error: build of '/nix/store/qf7g3fql63g10cfil651xmp7p7wiw3xs-handy-frontend-deps-0.9.5.drv' failed: hash mismatch in f…
         specified: sha256-D2NbqAu3kWWwVlSJ8gjjfU2+Ibej/00D422kVbokeGw=
            got:    sha256-xah6LfeXdGTYikbsjSDEexGayHVz24CnvcL2/mT5tWA=
```
