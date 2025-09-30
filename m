From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.269.0 -> 0.270.0
Date: Tue, 30 Sep 2025 07:12:33 +0000
Message-ID: <447346.c3350332685@nixpkgs.nixlore.dev>
In-Reply-To: <447346@nixpkgs.nixlore.dev>
References: <447346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447346#issuecomment-3350332685
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447346`
Commit: [`1e55482f515e1d626392a20eff196d2670cc9908`](https://github.com/NixOS/nixpkgs/commit/1e55482f515e1d626392a20eff196d2670cc9908) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e55482f515e1d626392a20eff196d2670cc9908..pull/447346/head))
Merge: [`694d8102112dc22866e9b64debe8662d9e794a1f`](https://github.com/NixOS/nixpkgs/commit/694d8102112dc22866e9b64debe8662d9e794a1f)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/18121272770

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- databricks-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- databricks-cli

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- databricks-cli

---

Error logs: `x86_64-darwin`

databricks-cli
<pre>2025/09/30 07:12:01 INFO Handover accepted session=eb1fa333-6c4b-4470-9075-5f6bc8090811
2025/09/30 07:12:01 INFO Client already connected, accepting handover session=eb1fa333-6c4b-4470-9075-5f6bc8090811
2025/09/30 07:12:01 INFO Handover accepted session=eb1fa333-6c4b-4470-9075-5f6bc8090811
2025/09/30 07:12:01 INFO SSHD process exited with state: signal: killed, &lt;nil&gt; session=eb1fa333-6c4b-4470-9075-5f6bc8090811
2025/09/30 07:12:01 INFO Releasing SSHD command resources session=eb1fa333-6c4b-4470-9075-5f6bc8090811
2025/09/30 07:12:01 ERROR Failed to wait for SSHD command: wait: no child processes session=eb1fa333-6c4b-4470-9075-5f6bc8090811
2025/09/30 07:12:01 INFO Proxy server finished session=eb1fa333-6c4b-4470-9075-5f6bc8090811
panic: Fail in goroutine after TestHandover has completed

goroutine 60 [running]:
testing.(*common).Fail(0xc000420000)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:960 +0xca
testing.(*common).Errorf(0xc000420000, {0x6147d12?, 0x645cbb8?}, {0xc0000e5fb0?, 0x645cd20?, 0xc0002a07b0?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1205 +0x59
github.com/databricks/cli/experimental/ssh/internal/proxy.createTestClient.func2()
	/nix/build/nix-9236-3319816185/source/experimental/ssh/internal/proxy/client_server_test.go:52 +0xf8
created by github.com/databricks/cli/experimental/ssh/internal/proxy.createTestClient in goroutine 58
	/nix/build/nix-9236-3319816185/source/experimental/ssh/internal/proxy/client_server_test.go:46 +0x2f1
FAIL	github.com/databricks/cli/experimental/ssh/internal/proxy	1.424s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- databricks-cli
