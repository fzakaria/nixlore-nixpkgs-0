From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: install shell completions
Date: Fri, 16 Oct 2026 18:34:11 +0000
Message-ID: <573242.c6222202289@nixpkgs.nixlore.dev>
In-Reply-To: <573242@nixpkgs.nixlore.dev>
References: <573242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573242#issuecomment-6222202289
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573242`
Commit: `4a69032b6c6bfb91e49b7a06d5abec01d4c4593f`

---
### `x86_64-linux`

  ✅ 1 package built:

- nono

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nono

---
### `aarch64-darwin`

  ✅ 1 package built:

- nono

---

nono
<pre>    proxy_command::tests::profile_extends_merges_allow_domain
    proxy_command::tests::profile_leaf_validity_carries_through
    proxy_command::tests::profile_tls_intercept_session_default_leaves_trust_off
    proxy_command::tests::profile_tls_intercept_trusted_rejected_off_macos
    proxy_command::tests::profile_without_extends_is_unchanged
    proxy_command::tests::proxy_ca_cert_conflicts_with_validity
    proxy_command::tests::proxy_ca_cert_requires_key
    proxy_command::tests::upstream_bypass_with_upstream_proxy_is_accepted
    proxy_command::tests::upstream_bypass_without_upstream_proxy_is_rejected
    proxy_command::tests::upstream_proxy_alone_carries_through
    rollback_runtime::tests::a_failed_ledger_append_is_reported_as_unrecorded
    rollback_runtime::tests::create_audit_state_uses_supplied_session_id
    sandbox_prepare::tests::claude_config_dir_env_keeps_default_keychain_service
    sandbox_prepare::tests::claude_config_dir_env_preserves_host_securestorage_dir
    sandbox_prepare::tests::resolved_workdir_ignores_stale_pwd
    sandbox_prepare::tests::resolved_workdir_prefers_pwd_symlink_over_getcwd_when_valid

test result: FAILED. 2149 passed; 53 failed; 10 ignored; 0 measured; 27 filtered out; finished in 1.51s

error: test failed, to rerun pass `-p nono-cli --bin nono`</pre>
