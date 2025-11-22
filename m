From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: init at 0.2.0
Date: Sat, 22 Nov 2025 09:47:33 +0000
Message-ID: <453751.c3566346347@nixpkgs.nixlore.dev>
In-Reply-To: <453751@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751#issuecomment-3566346347
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453751`
Commit: [`40c4050a3e082f099ad1d8c1dc6e974f36a952bb`](https://github.com/NixOS/nixpkgs/commit/40c4050a3e082f099ad1d8c1dc6e974f36a952bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40c4050a3e082f099ad1d8c1dc6e974f36a952bb..pull/453751/head))
Merge: [`356a53c5fe07c1846a082b810c6e2c18b2274ca0`](https://github.com/NixOS/nixpkgs/commit/356a53c5fe07c1846a082b810c6e2c18b2274ca0)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19593486442

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- termirs

---

Error logs: `x86_64-darwin`

termirs
<pre>
thread &#x27;async_ssh_client::tests::test_sftp_send_large_file&#x27; panicked at src/async_ssh_client.rs:2509:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- async_ssh_client::tests::test_sftp_send_receive_roundtrip stdout ----

thread &#x27;async_ssh_client::tests::test_sftp_send_receive_roundtrip&#x27; panicked at src/async_ssh_client.rs:2611:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    async_ssh_client::tests::test_port_forwarding
    async_ssh_client::tests::test_port_forwarding_recovers_after_session_drop
    async_ssh_client::tests::test_sftp_receive_large_file
    async_ssh_client::tests::test_sftp_send_large_file
    async_ssh_client::tests::test_sftp_send_receive_roundtrip

test result: FAILED. 28 passed; 5 failed; 2 ignored; 0 measured; 3 filtered out; finished in 1.93s

error: test failed, to rerun pass `--bin termirs`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- termirs

---

Error logs: `aarch64-darwin`

termirs
<pre>
thread &#x27;async_ssh_client::tests::test_sftp_send_large_file&#x27; panicked at src/async_ssh_client.rs:2509:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- async_ssh_client::tests::test_sftp_send_receive_roundtrip stdout ----

thread &#x27;async_ssh_client::tests::test_sftp_send_receive_roundtrip&#x27; panicked at src/async_ssh_client.rs:2611:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    async_ssh_client::tests::test_port_forwarding
    async_ssh_client::tests::test_port_forwarding_recovers_after_session_drop
    async_ssh_client::tests::test_sftp_receive_large_file
    async_ssh_client::tests::test_sftp_send_large_file
    async_ssh_client::tests::test_sftp_send_receive_roundtrip

test result: FAILED. 28 passed; 5 failed; 2 ignored; 0 measured; 3 filtered out; finished in 1.01s

error: test failed, to rerun pass `--bin termirs`</pre>
