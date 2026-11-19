From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-pass-cli: 2.7.0 -> 2.7.1
Date: Thu, 19 Nov 2026 09:07:20 +0000
Message-ID: <529921.c7004669864@nixpkgs.nixlore.dev>
In-Reply-To: <529921@nixpkgs.nixlore.dev>
References: <529921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529921#issuecomment-7004669864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529921`
Commit: `cc25e43343fd2965476f0de30be096baeca1721c`

---
### `x86_64-linux`

  ✅ 1 package built:

- proton-pass-cli

---
### `aarch64-linux`

  ✅ 1 package built:

- proton-pass-cli

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- proton-pass-cli

---

proton-pass-cli
<pre>    telemetry::tests::test_send_telemetry_with_single_event
    telemetry::tests::test_send_telemetry_with_two_events
    telemetry::tests::test_send_telemetry_with_zero_events
    user::access::tests::test_get_user_access_returns_other_proton_error
    user::access::tests::test_get_user_access_returns_session_locked_error
    user::lock::tests::check_on_locked_session_returns_locked
    user::lock::tests::check_with_other_error_fails
    user::lock::tests::check_with_unlocked_lock_returns_unlocked_secs
    user::lock::tests::check_without_lock_returns_no_lock
    vault::create::tests::test_create_vault
    vault::delete::tests::test_delete_vault
    vault::list::tests::test_list_vaults_empty
    vault::list::tests::test_list_vaults_with_content_filters_item_share
    vault::transfer::tests::test_transfer_ownership_item_share
    vault::transfer::tests::test_transfer_ownership_not_owner
    vault::transfer::tests::test_transfer_ownership_success

test result: FAILED. 200 passed; 129 failed; 2 ignored; 0 measured; 0 filtered out; finished in 0.30s

error: test failed, to rerun pass `-p pass --lib`</pre>
