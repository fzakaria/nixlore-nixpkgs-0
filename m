From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedr: 0.7.0 -> 0.8.0
Date: Sun, 17 May 2026 10:36:03 +0000
Message-ID: <521211.c4470315537@nixpkgs.nixlore.dev>
In-Reply-To: <521211@nixpkgs.nixlore.dev>
References: <521211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521211#issuecomment-4470315537
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521211`
Commit: [`d3943d4ccf2de9bbff75746af35b52d752d69e8f`](https://github.com/NixOS/nixpkgs/commit/d3943d4ccf2de9bbff75746af35b52d752d69e8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3943d4ccf2de9bbff75746af35b52d752d69e8f..pull/521211/head))
Merge: [`7f83b3cfd4b16200ddad0f4179dd0f581f4bd6fc`](https://github.com/NixOS/nixpkgs/commit/7f83b3cfd4b16200ddad0f4179dd0f581f4bd6fc)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25988182204

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feedr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- feedr

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feedr

---

Error logs: `x86_64-darwin`

feedr
<pre>---- feed::tests::test_extract_article_rejects_non_http_scheme stdout ----

thread &#x27;reqwest-internal-sync-runtime&#x27; (166989) panicked at /nix/build/nix-48000-1489762889/feedr-0.8.0-vendor/source-registry-0/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread &#x27;feed::tests::test_extract_article_rejects_non_http_scheme&#x27; (166987) panicked at /nix/build/nix-48000-1489762889/feedr-0.8.0-vendor/source-registry-0/reqwest-0.11.27/src/blocking/client.rs:1215:5:
event loop thread panicked

failures:
    feed::tests::test_extract_article_does_not_send_authorization_header
    feed::tests::test_extract_article_follows_safe_redirect_to_public_target
    feed::tests::test_extract_article_rejects_non_html_content_type
    feed::tests::test_extract_article_rejects_non_http_scheme
    feed::tests::test_extract_article_rejects_oversized_content_length
    feed::tests::test_extract_article_rejects_redirect_into_private_ip_via_safe_client

test result: FAILED. 203 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.09s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feedr

---

Error logs: `aarch64-darwin`

feedr
<pre>---- feed::tests::test_extract_article_rejects_non_http_scheme stdout ----

thread &#x27;reqwest-internal-sync-runtime&#x27; (65131) panicked at /nix/build/nix-12600-3202296530/feedr-0.8.0-vendor/source-registry-0/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread &#x27;feed::tests::test_extract_article_rejects_non_http_scheme&#x27; (65128) panicked at /nix/build/nix-12600-3202296530/feedr-0.8.0-vendor/source-registry-0/reqwest-0.11.27/src/blocking/client.rs:1215:5:
event loop thread panicked

failures:
    feed::tests::test_extract_article_does_not_send_authorization_header
    feed::tests::test_extract_article_follows_safe_redirect_to_public_target
    feed::tests::test_extract_article_rejects_non_html_content_type
    feed::tests::test_extract_article_rejects_non_http_scheme
    feed::tests::test_extract_article_rejects_oversized_content_length
    feed::tests::test_extract_article_rejects_redirect_into_private_ip_via_safe_client

test result: FAILED. 203 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--lib`</pre>
