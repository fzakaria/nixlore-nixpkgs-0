From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: init at 0.2.0
Date: Thu, 23 Oct 2025 12:39:16 +0000
Message-ID: <453751.c3436710800@nixpkgs.nixlore.dev>
In-Reply-To: <453751@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751#issuecomment-3436710800
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453751`
Commit: [`2b04ee59c01e72f2de8f78a117d60907d523d202`](https://github.com/NixOS/nixpkgs/commit/2b04ee59c01e72f2de8f78a117d60907d523d202) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b04ee59c01e72f2de8f78a117d60907d523d202..pull/453751/head))
Merge: [`fc4bd2485f8763476d28938398d0ea105af1de42`](https://github.com/NixOS/nixpkgs/commit/fc4bd2485f8763476d28938398d0ea105af1de42)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18747737145

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- termirs

---

Error logs: `x86_64-darwin`

termirs
<pre>thread &#x27;async_ssh_client::tests::test_sftp_send_large_file&#x27; panicked at src/async_ssh_client.rs:2014:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- async_ssh_client::tests::test_sftp_send_receive_roundtrip stdout ----

thread &#x27;async_ssh_client::tests::test_sftp_send_receive_roundtrip&#x27; panicked at src/async_ssh_client.rs:2112:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    async_ssh_client::tests::test_connect_embedded_server
    async_ssh_client::tests::test_connect_embedded_server_auto_load_key
    async_ssh_client::tests::test_connect_embedded_server_public_key
    async_ssh_client::tests::test_sftp_receive_large_file
    async_ssh_client::tests::test_sftp_send_large_file
    async_ssh_client::tests::test_sftp_send_receive_roundtrip

test result: FAILED. 18 passed; 6 failed; 2 ignored; 0 measured; 0 filtered out; finished in 1.48s

error: test failed, to rerun pass `--bin termirs`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- termirs

---

Error logs: `aarch64-darwin`

termirs
<pre>thread &#x27;async_ssh_client::tests::test_sftp_send_large_file&#x27; panicked at src/async_ssh_client.rs:2014:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- async_ssh_client::tests::test_sftp_send_receive_roundtrip stdout ----

thread &#x27;async_ssh_client::tests::test_sftp_send_receive_roundtrip&#x27; panicked at src/async_ssh_client.rs:2112:14:
failed to start embedded server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    async_ssh_client::tests::test_connect_embedded_server
    async_ssh_client::tests::test_connect_embedded_server_auto_load_key
    async_ssh_client::tests::test_connect_embedded_server_public_key
    async_ssh_client::tests::test_sftp_receive_large_file
    async_ssh_client::tests::test_sftp_send_large_file
    async_ssh_client::tests::test_sftp_send_receive_roundtrip

test result: FAILED. 18 passed; 6 failed; 2 ignored; 0 measured; 0 filtered out; finished in 1.01s

error: test failed, to rerun pass `--bin termirs`</pre>
