From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dalfox: build with rustPlatform
Date: Tue, 30 Jun 2026 14:16:21 +0000
Message-ID: <537065.c4844448954@nixpkgs.nixlore.dev>
In-Reply-To: <537065@nixpkgs.nixlore.dev>
References: <537065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537065#issuecomment-4844448954
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537065`
Commit: `847f4f9c0bbb252c42afa486ec052c12d7bcf7fe`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dalfox

---

dalfox
<pre>
failures:
    oob::interactsh::tests::payload_url_is_33_char_host_and_correlates
    scanning::light_verify::tests::test_verify_dom_xss_light_full_handler_reflection_verifies
    scanning::light_verify::tests::test_verify_dom_xss_light_location_body
    scanning::light_verify::tests::test_verify_dom_xss_light_location_header
    scanning::light_verify::tests::test_verify_dom_xss_light_location_json_body
    scanning::light_verify::tests::test_verify_dom_xss_light_location_multipart_body
    scanning::light_verify::tests::test_verify_dom_xss_light_marker_element_present_without_payload
    scanning::light_verify::tests::test_verify_dom_xss_light_marker_without_surviving_handler_demoted
    scanning::light_verify::tests::test_verify_dom_xss_light_raw_reflection_without_marker_evidence
    scanning::light_verify::tests::test_verify_dom_xss_light_redirection
    scanning::light_verify::tests::test_verify_dom_xss_light_returns_none_response_on_request_failure
    scanning::light_verify::tests::test_verify_dom_xss_light_sets_csp_hint_when_inline_handlers_blocked
    scanning::light_verify::tests::test_verify_dom_xss_light_truncated_handler_reflection_demoted
    server::tests::test_mark_job_error_fires_webhook_with_error_status
    target_parser::tests::test_client_cache_separates_on_insecure
    utils::http::tests::test_build_preflight_request_get_sets_range_and_headers
    utils::http::tests::test_build_preflight_request_head_ignores_range
    utils::http::tests::test_read_body_capped_handles_utf8_split_at_cap
    utils::http::tests::test_read_body_capped_returns_small_body_whole
    utils::http::tests::test_read_body_capped_truncates_oversized_body
    utils::http::tests::user_accept_encoding_header_is_dropped_to_keep_decompression

test result: FAILED. 1832 passed; 21 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.79s

error: test failed, to rerun pass `--lib`
</pre>
