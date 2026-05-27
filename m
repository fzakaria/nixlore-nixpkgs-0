From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Wed, 27 May 2026 01:31:56 +0000
Message-ID: <524489.c4550467617@nixpkgs.nixlore.dev>
In-Reply-To: <524489@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#issuecomment-4550467617
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524489`
Commit: [`3cdfe74e06269b353f77c494ded25f71a377a7e3`](https://github.com/NixOS/nixpkgs/commit/3cdfe74e06269b353f77c494ded25f71a377a7e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cdfe74e06269b353f77c494ded25f71a377a7e3..pull/524489/head))
Merge: [`988de26a2129ef7eda18579f20d2f6158b43988f`](https://github.com/NixOS/nixpkgs/commit/988de26a2129ef7eda18579f20d2f6158b43988f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26484301952

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cc-switch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cc-switch

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cc-switch

---

cc-switch
<pre>test tray::tests::unknown_tiers_return_none ... ok
test tray::tests::worst_emoji_reflects_highest_utilization ... ok
test usage_script::tests::test_https_bypass_prevention ... ok
test usage_script::tests::test_port_comparison ... ok
test session_manager::providers::opencode::tests::scan_sessions_sqlite_reads_temp_database ... ok

failures:

---- services::provider::tests::update_current_claude_provider_syncs_live_when_proxy_takeover_detected_without_backup stdout ----

thread &#x27;services::provider::tests::update_current_claude_provider_syncs_live_when_proxy_takeover_detected_without_backup&#x27; (128180) panicked at src/services/provider/mod.rs:418:14:
start proxy service: &quot;启动代理服务器失败: 地址绑定失败: Operation not permitted (os error 1)&quot;

failures:
    services::provider::tests::update_current_claude_provider_syncs_live_when_proxy_takeover_detected_without_backup

test result: FAILED. 1178 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.72s

error: test failed, to rerun pass `--lib`</pre>
