From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 09:35:41 +0000
Message-ID: <519665.c4439494892@nixpkgs.nixlore.dev>
In-Reply-To: <519665@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#issuecomment-4439494892
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519665`
Commit: [`ab7e0aab00c9f4921a3fa28da2068455945a21f5`](https://github.com/NixOS/nixpkgs/commit/ab7e0aab00c9f4921a3fa28da2068455945a21f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab7e0aab00c9f4921a3fa28da2068455945a21f5..pull/519665/head))
Merge: [`25eeab45e3ca50cf45e3186ec2c6f418eee26f0a`](https://github.com/NixOS/nixpkgs/commit/25eeab45e3ca50cf45e3186ec2c6f418eee26f0a)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25788679671

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zeroclaw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zeroclaw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zeroclaw

---

Error logs: `x86_64-darwin`

zeroclaw
<pre>
thread &#x27;integration::telegram_finalize_draft::finalize_draft_treats_not_modified_as_success&#x27; (210449) panicked at /nix/build/nix-5098-3774696670/zeroclaw-0.7.5-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    integration::telegram_attachment_fallback::document_only_message_falls_back_to_text
    integration::telegram_attachment_fallback::document_url_failure_falls_back_to_text_link
    integration::telegram_attachment_fallback::multiple_attachments_independent_fallback
    integration::telegram_attachment_fallback::photo_url_failure_falls_back_to_text_link
    integration::telegram_attachment_fallback::successful_attachment_no_fallback
    integration::telegram_attachment_fallback::text_portion_delivered_before_attachment_failure
    integration::telegram_finalize_draft::finalize_draft_plain_retry_treats_not_modified_as_success
    integration::telegram_finalize_draft::finalize_draft_sends_fresh_message_after_successful_delete
    integration::telegram_finalize_draft::finalize_draft_skips_send_message_when_delete_fails
    integration::telegram_finalize_draft::finalize_draft_treats_not_modified_as_success

test result: FAILED. 149 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.56s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zeroclaw

---

Error logs: `aarch64-darwin`

zeroclaw
<pre>
thread &#x27;integration::telegram_finalize_draft::finalize_draft_treats_not_modified_as_success&#x27; (247958) panicked at /nix/build/nix-49702-753633444/zeroclaw-0.7.5-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    integration::telegram_attachment_fallback::document_only_message_falls_back_to_text
    integration::telegram_attachment_fallback::document_url_failure_falls_back_to_text_link
    integration::telegram_attachment_fallback::multiple_attachments_independent_fallback
    integration::telegram_attachment_fallback::photo_url_failure_falls_back_to_text_link
    integration::telegram_attachment_fallback::successful_attachment_no_fallback
    integration::telegram_attachment_fallback::text_portion_delivered_before_attachment_failure
    integration::telegram_finalize_draft::finalize_draft_plain_retry_treats_not_modified_as_success
    integration::telegram_finalize_draft::finalize_draft_sends_fresh_message_after_successful_delete
    integration::telegram_finalize_draft::finalize_draft_skips_send_message_when_delete_fails
    integration::telegram_finalize_draft::finalize_draft_treats_not_modified_as_success

test result: FAILED. 149 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.31s

error: test failed, to rerun pass `--test integration`</pre>
