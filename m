From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telemt: skip flaky tests
Date: Thu, 14 May 2026 04:30:40 +0000
Message-ID: <519998.c4447539450@nixpkgs.nixlore.dev>
In-Reply-To: <519998@nixpkgs.nixlore.dev>
References: <519998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519998#issuecomment-4447539450
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519998`
Commit: [`004f012b56985667a58c1c00722076ad51621a10`](https://github.com/NixOS/nixpkgs/commit/004f012b56985667a58c1c00722076ad51621a10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/004f012b56985667a58c1c00722076ad51621a10..pull/519998/head))
Merge: [`8d4af4400ff3362860fb951224c6a79cacbf572d`](https://github.com/NixOS/nixpkgs/commit/8d4af4400ff3362860fb951224c6a79cacbf572d)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25840852325

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- telemt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- telemt

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- telemt

---

Error logs: `x86_64-darwin`

telemt
<pre>    proxy::masking::security_tests::adversarial_enabled_refused_and_reachable_collapse_to_same_bucket
    proxy::masking::security_tests::backend_connect_refusal_completes_within_bounded_mask_budget
    proxy::masking::security_tests::backend_connect_refusal_waits_mask_connect_budget_before_fallback
    proxy::masking::security_tests::backend_reachable_fast_response_waits_mask_outcome_budget
    proxy::masking::security_tests::backend_reachable_slow_response_not_padded_twice
    proxy::masking::security_tests::backend_unavailable_falls_back_to_silent_consume
    proxy::masking::security_tests::bad_client_probe_is_forwarded_verbatim_to_mask_backend
    proxy::masking::security_tests::light_fuzz_mask_enabled_outcomes_preserve_coarse_budget
    proxy::masking::security_tests::mask_enabled_idle_relay_is_closed_by_idle_timeout_before_global_relay_timeout
    proxy::masking::security_tests::proxy_header_write_error_on_tcp_path_still_honors_coarse_outcome_budget
    proxy::masking::security_tests::proxy_protocol_v1_header_is_sent_before_probe
    proxy::masking::security_tests::proxy_protocol_v1_mixed_family_falls_back_to_unknown_header
    proxy::masking::security_tests::proxy_protocol_v2_header_is_sent_before_probe
    proxy::masking::security_tests::reachable_backend_one_response_then_silence_is_cut_by_idle_timeout
    proxy::masking::security_tests::relay_to_mask_preserves_backend_response_after_client_half_close
    proxy::masking::security_tests::tls_scanner_probe_keeps_http_like_fallback_surface

test result: FAILED. 1421 passed; 220 failed; 68 ignored; 0 measured; 2 filtered out; finished in 228.16s

error: test failed, to rerun pass `--bin telemt`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- telemt

---

Error logs: `aarch64-darwin`

telemt
<pre>    proxy::masking::security_tests::adversarial_enabled_refused_and_reachable_collapse_to_same_bucket
    proxy::masking::security_tests::backend_connect_refusal_completes_within_bounded_mask_budget
    proxy::masking::security_tests::backend_connect_refusal_waits_mask_connect_budget_before_fallback
    proxy::masking::security_tests::backend_reachable_fast_response_waits_mask_outcome_budget
    proxy::masking::security_tests::backend_reachable_slow_response_not_padded_twice
    proxy::masking::security_tests::backend_unavailable_falls_back_to_silent_consume
    proxy::masking::security_tests::bad_client_probe_is_forwarded_verbatim_to_mask_backend
    proxy::masking::security_tests::light_fuzz_mask_enabled_outcomes_preserve_coarse_budget
    proxy::masking::security_tests::mask_enabled_idle_relay_is_closed_by_idle_timeout_before_global_relay_timeout
    proxy::masking::security_tests::proxy_header_write_error_on_tcp_path_still_honors_coarse_outcome_budget
    proxy::masking::security_tests::proxy_protocol_v1_header_is_sent_before_probe
    proxy::masking::security_tests::proxy_protocol_v1_mixed_family_falls_back_to_unknown_header
    proxy::masking::security_tests::proxy_protocol_v2_header_is_sent_before_probe
    proxy::masking::security_tests::reachable_backend_one_response_then_silence_is_cut_by_idle_timeout
    proxy::masking::security_tests::relay_to_mask_preserves_backend_response_after_client_half_close
    proxy::masking::security_tests::tls_scanner_probe_keeps_http_like_fallback_surface

test result: FAILED. 1423 passed; 218 failed; 68 ignored; 0 measured; 2 filtered out; finished in 223.44s

error: test failed, to rerun pass `--bin telemt`</pre>
