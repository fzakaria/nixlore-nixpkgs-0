From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkrun-efi: 1.18.0 -> 1.19.0
Date: Sun, 07 Jun 2026 17:54:28 +0000
Message-ID: <528610.c4643464626@nixpkgs.nixlore.dev>
In-Reply-To: <528610@nixpkgs.nixlore.dev>
References: <528610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528610#issuecomment-4643464626
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528610`
Commit: `1db4229f84f21cd483ad12a8ff689534a37dd8d0`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- snouty

  :white_check_mark: 11 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- colima
- krunkit
- libkrun-efi
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup

---

snouty
<pre>    failures:
        api::tests::cache_serves_repeated_get_with_cache_control

    test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 176 filtered out; finished in 0.00s

  stderr ---
    The application panicked (crashed).
    Message:  Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
    Location: /nix/var/nix/builds/nix-79700-3501842363/snouty-0.5.0-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107

    Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
    Run with RUST_BACKTRACE=full to include source snippets.

  Cancelling due to test failure: 1 test still running
        PASS [   0.011s] snouty api::tests::format_api_client_error_keeps_snippet_for_non_empty_invalid_payload
------------
     Summary [   0.052s] 5/288 tests run: 4 passed, 1 failed, 0 skipped
        FAIL [   0.017s] snouty api::tests::cache_serves_repeated_get_with_cache_control
warning: 283/288 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
error: test run failed</pre>
