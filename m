From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.267.0 -> 0.269.0
Date: Fri, 19 Sep 2025 07:47:31 +0000
Message-ID: <444231.c3311034476@nixpkgs.nixlore.dev>
In-Reply-To: <444231@nixpkgs.nixlore.dev>
References: <444231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444231#issuecomment-3311034476
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444231`
Commit: [`c04bcb89a62a70fb64e67823f9fc257bb18aa055`](https://github.com/NixOS/nixpkgs/commit/c04bcb89a62a70fb64e67823f9fc257bb18aa055) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c04bcb89a62a70fb64e67823f9fc257bb18aa055..pull/444231/head))
Merge: [`ebdc6f8a3cb8663366bc689b9dc838bd0bbb3bb9`](https://github.com/NixOS/nixpkgs/commit/ebdc6f8a3cb8663366bc689b9dc838bd0bbb3bb9)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/17851626949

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
<pre>2025/09/19 07:47:04 INFO Handover accepted session=e8d490bb-c903-4f8b-a3ec-ca3f8aaabe16
2025/09/19 07:47:04 INFO Client already connected, accepting handover session=e8d490bb-c903-4f8b-a3ec-ca3f8aaabe16
2025/09/19 07:47:04 INFO Handover accepted session=e8d490bb-c903-4f8b-a3ec-ca3f8aaabe16
2025/09/19 07:47:04 INFO SSHD process exited with state: signal: killed, &lt;nil&gt; session=e8d490bb-c903-4f8b-a3ec-ca3f8aaabe16
2025/09/19 07:47:04 INFO Releasing SSHD command resources session=e8d490bb-c903-4f8b-a3ec-ca3f8aaabe16
2025/09/19 07:47:04 ERROR Failed to wait for SSHD command: wait: no child processes session=e8d490bb-c903-4f8b-a3ec-ca3f8aaabe16
2025/09/19 07:47:04 INFO Proxy server finished session=e8d490bb-c903-4f8b-a3ec-ca3f8aaabe16
panic: Fail in goroutine after TestHandover has completed

goroutine 92 [running]:
testing.(*common).Fail(0xc000408700)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:960 +0xca
testing.(*common).Errorf(0xc000408700, {0x5e6fd6e?, 0x6184bc8?}, {0xc0000e7fb0?, 0x6184d40?, 0xc000134420?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1205 +0x59
github.com/databricks/cli/experimental/ssh/internal/proxy.createTestClient.func2()
	/nix/build/nix-build-databricks-cli-0.269.0.drv-7922-2777269089/source/experimental/ssh/internal/proxy/client_server_test.go:52 +0xf8
created by github.com/databricks/cli/experimental/ssh/internal/proxy.createTestClient in goroutine 90
	/nix/build/nix-build-databricks-cli-0.269.0.drv-7922-2777269089/source/experimental/ssh/internal/proxy/client_server_test.go:46 +0x2f1
FAIL	github.com/databricks/cli/experimental/ssh/internal/proxy	1.043s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- databricks-cli
