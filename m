From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workmux: init at 0.1.184
Date: Thu, 23 Apr 2026 02:49:26 +0000
Message-ID: <511317.c4301410866@nixpkgs.nixlore.dev>
In-Reply-To: <511317@nixpkgs.nixlore.dev>
References: <511317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511317#issuecomment-4301410866
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511317`
Commit: `967ffc451c4193994ea99666716bd9160d3b8a1c`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- workmux

---

Error logs: `aarch64-darwin`

workmux
<pre>    sandbox::network_proxy::tests::proxy_rejects_unlisted_domain
    sandbox::network_proxy::tests::proxy_rejects_wrong_auth
    sandbox::network_proxy::tests::proxy_token_is_nonempty
    sandbox::rpc::tests::test_client_server_heartbeat_roundtrip
    sandbox::rpc::tests::test_client_server_invalid_token
    sandbox::rpc::tests::test_exec_allowed_command
    sandbox::rpc::tests::test_exec_disallowed_command
    sandbox::rpc::tests::test_exec_env_sanitized
    sandbox::rpc::tests::test_exec_exit_code_propagated
    sandbox::rpc::tests::test_exec_invalid_command_name
    sandbox::rpc::tests::test_exec_multiple_commands_on_same_connection
    sandbox::rpc::tests::test_exec_nonexistent_command
    sandbox::rpc::tests::test_exec_sandbox_blocks_ssh_read
    sandbox::rpc::tests::test_exec_shell_metacharacters_in_args_not_interpreted
    sandbox::rpc::tests::test_exec_stderr_captured
    sandbox::rpc::tests::test_server_bind_assigns_port

test result: FAILED. 957 passed; 22 failed; 4 ignored; 0 measured; 0 filtered out; finished in 0.11s

error: test failed, to rerun pass `--bin workmux`</pre>
