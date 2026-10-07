From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.49.0 -> 1.55.0
Date: Wed, 07 Oct 2026 08:06:39 +0000
Message-ID: <569940.c6033730383@nixpkgs.nixlore.dev>
In-Reply-To: <569940@nixpkgs.nixlore.dev>
References: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940#issuecomment-6033730383
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  error: Cannot build '/nix/store/nxy5zw82sw143gmblb8i6klbimvma4ks-goose-cli-1.53.0.drv'.
         Reason: builder failed with exit code 101.
         Output paths:
           /nix/store/nqsdilyf76v1w60acri8vca7q7sfcgh7-goose-cli-1.53.0
         Last 25 log lines:
         > test peerbook::tests::corrupt_book_is_an_error_not_an_empty_book ... ok
         > test peerbook::tests::rejects_malformed_card ... ok
         > test relay::tests::custom_builds_relay_mode ... ok
         > test relay::tests::custom_strips_auth_from_advertised ... ok
         > test relay::tests::default_advertises_no_urls ... ok
         > test peerbook::tests::save_get_remove ... ok
         > test trust::tests::accept_clears_prior_revocation ... ok
         > test trust::tests::allowlist_gates ... ok
         > test trust::tests::corrupt_file_is_a_hard_error_not_an_empty_book ... ok
         > test peerbook::tests::rename_rules ... ok
         > test trust::tests::missing_file_is_an_empty_book ... ok
         > test trust::tests::persists_across_reload ... ok
         > test trust::tests::revocation_removes_and_blocks ... ok
         > test trust::tests::update_persists_the_mutation ... ok
         > test trust::tests::concurrent_updates_do_not_lose_writes ... ok
         >
         > test result: ok. 29 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
         >
         >      Running tests/end_to_end.rs (target/aarch64-apple-darwin/release/deps/end_to_end-9fca3cad0f9ac5f6)
         >
         > running 6 tests
         > error: test failed, to rerun pass `-p goose-roaming --test end_to_end`
         >
         > Caused by:
         >   process didn't exit successfully: `/nix/build/nix-7382-3945134558/source/target/aarch64-apple-darwin/release/deps/end_to_end-9fca3cad0f9ac5f6 '--skip=config::base::tests::test_multiple_secrets' '--skip=config::base::tests::test_secret_management' '--skip=config::signup_tetrate::tests::test_configure_tetrate' '--skip=tracing::langfuse_layer::tests::test_create_langfuse_observer' '--skip=providers::gcpauth::tests::test_token_refresh_race_condition' --skip=test_concurrent_access '--skip=providers::command_auth::tests::command_runs_with_configured_cwd_and_resolves_relative_path' --skip=relay_to_direct_upgrade_loses_no_data '--skip=hooks::tests::matcher_filters_by_tool_name' --skip=test_steer_session_adds_input_to_active_prompt '--skip=agents::agent::tests::tool_dispatch_records_gen_ai_span_attributes' '--skip=recipes::extract_from_cli::tests::test_extract_recipe_info_from_cli_basic' '--skip=recipes::extract_from_cli::tests::test_extract_recipe_info_from_cli_with_additional_sub_recipes' '--skip=recipes::recipe::tests::load_recipe::test_load_recipe_success' --skip=test_session_id_matches_across_calls --skip=test_session_id_propagation_to_llm --skip=test_custom_dictation_secret_save_delete` (signal: 11, SIGSEGV: invalid memory reference)
```
