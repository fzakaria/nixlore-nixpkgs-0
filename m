From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dexter: 0.7.2 -> 0.8.1
Date: Mon, 07 Dec 2026 15:49:08 +0000
Message-ID: <598807.c7487564882@nixpkgs.nixlore.dev>
In-Reply-To: <598807@nixpkgs.nixlore.dev>
References: <598807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598807#issuecomment-7487564882
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598807`
Commit: `2e6264ecb4f40bb7c562f3bbc7c37fbbbfe94dd5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- dexter

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- dexter

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- dexter

---

dexter
<pre># github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:126949:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
126949 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
sqlite3-binding.c: In function &#x27;unistrFunc&#x27;:
sqlite3-binding.c:132979:15: warning: initialization discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
132979 |     char *z = strchr(&amp;zIn[i],&#x27;\\&#x27;);
       |               ^~~~~~
--- FAIL: TestIntegration_InitExistingIndexKeepsDaemonRunning (1.40s)
    integration_test.go:653: lookup did not start a workspace daemon
2026/12/07 15:48:47 Dexter 0.8.1 MCP for /build/TestIntegration_MCPStdio1060207079/002 (log: /tmp/dxt4102053646/dexter-1000/da3f4a2f5b955238ab439c2b9c8915d0.log)
2026/12/07 15:48:47 MCP session workspace: /build/TestIntegration_MCPStdio1060207079/002 (command line; log: /tmp/dxt4102053646/dexter-1000/da3f4a2f5b955238ab439c2b9c8915d0.log)
2026/12/07 15:48:49 Dexter 0.8.1 MCP for /build/TestIntegration_MCPStdio_EmptyIndexBuildsOnStartup3603886968/002 (log: /tmp/dxt4102053646/dexter-1000/c773aad14092b31bbdf35632430b0700.log)
2026/12/07 15:48:49 MCP session workspace: /build/TestIntegration_MCPStdio_EmptyIndexBuildsOnStartup3603886968/002 (command line; log: /tmp/dxt4102053646/dexter-1000/c773aad14092b31bbdf35632430b0700.log)
2026/12/07 15:48:51 Dexter 0.8.1 MCP for /build/TestIntegration_MCPSharesWorkspaceDaemon567771363/002 (log: /tmp/dxt4102053646/dexter-1000/1f15ac904a5bc20f6afb25c4c827e7e5.log)
2026/12/07 15:48:51 MCP session workspace: /build/TestIntegration_MCPSharesWorkspaceDaemon567771363/002 (command line; log: /tmp/dxt4102053646/dexter-1000/1f15ac904a5bc20f6afb25c4c827e7e5.log)
FAIL
FAIL	github.com/remoteoss/dexter	51.849s
FAIL</pre>

---

dexter
<pre># github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:126949:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
126949 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
sqlite3-binding.c: In function &#x27;unistrFunc&#x27;:
sqlite3-binding.c:132979:15: warning: initialization discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
132979 |     char *z = strchr(&amp;zIn[i],&#x27;\\&#x27;);
       |               ^~~~~~
--- FAIL: TestIntegration_InitExistingIndexKeepsDaemonRunning (1.21s)
    integration_test.go:653: lookup did not start a workspace daemon
2026/12/07 15:48:12 Dexter 0.8.1 MCP for /build/TestIntegration_MCPStdio1934369278/002 (log: /tmp/dxt628300251/dexter-1000/29a3970f125744851d5aa10b14de1bba.log)
2026/12/07 15:48:12 MCP session workspace: /build/TestIntegration_MCPStdio1934369278/002 (command line; log: /tmp/dxt628300251/dexter-1000/29a3970f125744851d5aa10b14de1bba.log)
2026/12/07 15:48:13 Dexter 0.8.1 MCP for /build/TestIntegration_MCPStdio_EmptyIndexBuildsOnStartup2859390669/002 (log: /tmp/dxt628300251/dexter-1000/d74d71d2bd391cb8f441accdbdf4150e.log)
2026/12/07 15:48:13 MCP session workspace: /build/TestIntegration_MCPStdio_EmptyIndexBuildsOnStartup2859390669/002 (command line; log: /tmp/dxt628300251/dexter-1000/d74d71d2bd391cb8f441accdbdf4150e.log)
2026/12/07 15:48:15 Dexter 0.8.1 MCP for /build/TestIntegration_MCPSharesWorkspaceDaemon3591498568/002 (log: /tmp/dxt628300251/dexter-1000/908c254fbb4f62befdd21e85f2116a36.log)
2026/12/07 15:48:15 MCP session workspace: /build/TestIntegration_MCPSharesWorkspaceDaemon3591498568/002 (command line; log: /tmp/dxt628300251/dexter-1000/908c254fbb4f62befdd21e85f2116a36.log)
FAIL
FAIL	github.com/remoteoss/dexter	35.260s
FAIL</pre>

---

dexter
<pre>Building subPackage ./internal/parser
Building subPackage ./internal/pathcase
Building subPackage ./internal/stdlib
Building subPackage ./internal/store
Building subPackage ./internal/treesitter
Building subPackage ./internal/version
Building subPackage ./internal/workspace
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestIntegration_InitExistingIndexKeepsDaemonRunning (1.91s)
    integration_test.go:653: lookup did not start a workspace daemon
2026/12/07 15:48:17 Dexter 0.8.1 MCP for /nix/var/nix/builds/nix-48979-3648329715/TestIntegration_MCPStdio370018586/002 (log: /tmp/dxt2979700621/dexter-351/eafe7180dea0e67239b6b3552c0ed586.log)
2026/12/07 15:48:17 MCP session workspace: /nix/var/nix/builds/nix-48979-3648329715/TestIntegration_MCPStdio370018586/002 (command line; log: /tmp/dxt2979700621/dexter-351/eafe7180dea0e67239b6b3552c0ed586.log)
2026/12/07 15:48:19 Dexter 0.8.1 MCP for /nix/var/nix/builds/nix-48979-3648329715/TestIntegration_MCPStdio_EmptyIndexBuildsOnStartup213367305/002 (log: /tmp/dxt2979700621/dexter-351/225360e7675e5671447fb6a80d11a724.log)
2026/12/07 15:48:19 MCP session workspace: /nix/var/nix/builds/nix-48979-3648329715/TestIntegration_MCPStdio_EmptyIndexBuildsOnStartup213367305/002 (command line; log: /tmp/dxt2979700621/dexter-351/225360e7675e5671447fb6a80d11a724.log)
2026/12/07 15:48:22 Dexter 0.8.1 MCP for /nix/var/nix/builds/nix-48979-3648329715/TestIntegration_MCPSharesWorkspaceDaemon4288873547/002 (log: /tmp/dxt2979700621/dexter-351/b7d39277f8829cdbb51f04d213342a7b.log)
2026/12/07 15:48:22 MCP session workspace: /nix/var/nix/builds/nix-48979-3648329715/TestIntegration_MCPSharesWorkspaceDaemon4288873547/002 (command line; log: /tmp/dxt2979700621/dexter-351/b7d39277f8829cdbb51f04d213342a7b.log)
FAIL
FAIL	github.com/remoteoss/dexter	68.505s
FAIL</pre>
