From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: enable structuredAttrs
Date: Mon, 30 Nov 2026 03:20:12 +0000
Message-ID: <595274.c7267801128@nixpkgs.nixlore.dev>
In-Reply-To: <595274@nixpkgs.nixlore.dev>
References: <595274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595274#issuecomment-7267801128
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595274`
Commit: `132b550596410f97e7eea80f7917d05cab40a6ed`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- cherry-studio
- mise

  ✅ 2 packages built:

- direnv
- vscode-extensions.mkhl.direnv

---

mise
<pre>        PASS [   0.007s] mise-util yaml::tests::number_display
        PASS [   0.008s] mise-util yaml::tests::reads_yaml_1_1_booleans_as_strings
        PASS [   0.008s] mise-util yaml::tests::round_trips_ambiguous_strings
        PASS [   0.008s] mise-util yaml::tests::untyped_non_finite_floats_are_rejected
        PASS [   0.008s] mise-util yaml_merge::tests::a_block_scalar_is_kept_or_replaced_cleanly
        PASS [   0.008s] mise-util yaml_merge::tests::a_flow_mapping_keeps_its_style_and_spacing
        PASS [   0.008s] mise-util yaml_merge::tests::a_new_nested_mapping_is_created
        PASS [   0.008s] mise-util yaml_merge::tests::a_scalar_is_replaced_by_a_mapping_and_back
        PASS [   0.008s] mise-util yaml_merge::tests::an_empty_or_comment_only_target_is_an_empty_mapping
        PASS [   0.008s] mise-util yaml_merge::tests::an_equal_value_is_not_rewritten
        PASS [   0.008s] mise-util yaml_merge::tests::edits_that_change_aliased_values_are_refused
        PASS [   0.008s] mise-util yaml_merge::tests::merging_is_idempotent
        PASS [   0.008s] mise-util yaml_merge::tests::nested_inserts_follow_the_existing_indentation
        PASS [   0.008s] mise-util yaml_merge::tests::sequences_are_replaced
        PASS [   0.008s] mise-util yaml_merge::tests::sets_keys_and_keeps_everything_else
        PASS [   0.008s] mise-util yaml_merge::tests::unusable_roots_are_errors
------------
     Summary [  84.240s] 4869 tests run: 4868 passed (1 slow), 1 failed, 37 skipped
  TRY 2 FAIL [   0.031s] mise toolset::running::tests::lists_every_process_on_macos
error: test run failed</pre>
