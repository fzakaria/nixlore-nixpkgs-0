From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] krunkit: install missing firmware; krunkit: add boot regression test; podman-desktop: add krunkit to closure on darwin
Date: Fri, 03 Jul 2026 00:47:16 +0000
Message-ID: <537683.c4871624682@nixpkgs.nixlore.dev>
In-Reply-To: <537683@nixpkgs.nixlore.dev>
References: <537683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537683#issuecomment-4871624682
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537683`
Commit: `2701da8aeee48de6387d9a45b25fcf296297378f`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- snouty

  :white_check_mark: 10 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- colima
- krunkit
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup

---

snouty
<pre>  stderr ---
    The application panicked (crashed).
    Message:  Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
    Location: /nix/var/nix/builds/nix-71733-2328688965/snouty-0.5.0-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107

    Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
    Run with RUST_BACKTRACE=full to include source snippets.

------------
     Summary [   0.060s] 17/288 tests run: 9 passed, 8 failed, 0 skipped
        FAIL [   0.033s] snouty api::tests::cache_serves_repeated_get_with_cache_control
        FAIL [   0.033s] snouty api::tests::format_response_dumps_status_and_redacts_set_cookie
        FAIL [   0.024s] snouty api::tests::launch_test_sends_snouty_user_agent
        FAIL [   0.023s] snouty api::tests::launch_test_uses_basic_auth
        FAIL [   0.022s] snouty api::tests::search_run_events_passes_query_through
        FAIL [   0.022s] snouty api::tests::stream_run_properties_follows_next_cursor
        FAIL [   0.022s] snouty api::tests::stream_run_properties_forwards_status_filter
        FAIL [   0.022s] snouty api::tests::stream_runs_follows_next_cursor
warning: 271/288 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
error: test run failed</pre>
