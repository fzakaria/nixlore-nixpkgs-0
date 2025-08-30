From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] dependabot-cli: 1.63.0 -> 1.71.0
Date: Sat, 30 Aug 2025 16:44:37 +0000
Message-ID: <438656.c3239394393@nixpkgs.nixlore.dev>
In-Reply-To: <438656@nixpkgs.nixlore.dev>
References: <438656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438656#issuecomment-3239394393
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with the sandbox on darwin, but I don't see it having ever passed with it.

## `nixpkgs-review` result for [#438656](https://github.com/NixOS/nixpkgs/pull/438656)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438656`
Commit: [`d1a6992b95e761c16e2c6dbbddd8720c814e40d8`](https://github.com/NixOS/nixpkgs/commit/d1a6992b95e761c16e2c6dbbddd8720c814e40d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1a6992b95e761c16e2c6dbbddd8720c814e40d8..pull/438656/head))
Merge: [`95608cbb69b3db67663e041aacdf47f1cab64fa0`](https://github.com/NixOS/nixpkgs/commit/95608cbb69b3db67663e041aacdf47f1cab64fa0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17345921101

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dependabot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dependabot-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dependabot-cli

---

Error logs: `x86_64-darwin`

dependabot-cli
<pre>Building subPackage ./internal/infra
Building subPackage ./internal/model
Building subPackage ./internal/server
buildPhase completed in 1 minutes 31 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/dependabot/cli/cmd/dependabot	0.652s [no tests to run]
    cli | 2025/08/30 16:22:34 Inserting $LOCAL_GITHUB_ACCESS_TOKEN into credentials
    cli | 2025/08/30 16:22:34 Inserting $LOCAL_GITHUB_ACCESS_TOKEN into credentials
    cli | 2025/08/30 16:22:34 Inserting $LOCAL_AZURE_ACCESS_TOKEN into credentials
    cli | 2025/08/30 16:22:34 Inserting artifacts credentials for org organization.
    cli | 2025/08/30 16:22:34 Using hostname: github.com api endpoint: https://api.github.com
    cli | 2025/08/30 16:22:34 Using hostname: example.com api endpoint: https://example.com/api/v3
    cli | 2025/08/30 16:22:34 Using hostname: example.com api endpoint: https://example.com/api/v3
--- FAIL: Test_extractInput (0.03s)
    --- FAIL: Test_extractInput/test_server (0.01s)
        update_test.go:312: failed to create listener: listen tcp 127.0.0.1:8080: bind: operation not permitted
FAIL
FAIL	github.com/dependabot/cli/cmd/dependabot/internal/cmd	0.706s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dependabot-cli

---

Error logs: `aarch64-darwin`

dependabot-cli
<pre>Building subPackage ./cmd/dependabot/internal/cmd
Building subPackage ./internal/infra
Building subPackage ./internal/model
Building subPackage ./internal/server
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/dependabot/cli/cmd/dependabot	0.010s [no tests to run]
    cli | 2025/08/30 16:19:25 Inserting $LOCAL_GITHUB_ACCESS_TOKEN into credentials
    cli | 2025/08/30 16:19:25 Inserting $LOCAL_GITHUB_ACCESS_TOKEN into credentials
    cli | 2025/08/30 16:19:25 Inserting $LOCAL_AZURE_ACCESS_TOKEN into credentials
    cli | 2025/08/30 16:19:25 Inserting artifacts credentials for org organization.
    cli | 2025/08/30 16:19:25 Using hostname: github.com api endpoint: https://api.github.com
    cli | 2025/08/30 16:19:25 Using hostname: example.com api endpoint: https://example.com/api/v3
    cli | 2025/08/30 16:19:25 Using hostname: example.com api endpoint: https://example.com/api/v3
--- FAIL: Test_extractInput (0.00s)
    --- FAIL: Test_extractInput/test_server (0.00s)
        update_test.go:312: failed to create listener: listen tcp 127.0.0.1:8080: bind: operation not permitted
FAIL
FAIL	github.com/dependabot/cli/cmd/dependabot/internal/cmd	0.014s
FAIL</pre>

---

## `nixpkgs-review` result for [#438656](https://github.com/NixOS/nixpkgs/pull/438656)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438656`
Commit: [`d1a6992b95e761c16e2c6dbbddd8720c814e40d8`](https://github.com/NixOS/nixpkgs/commit/d1a6992b95e761c16e2c6dbbddd8720c814e40d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1a6992b95e761c16e2c6dbbddd8720c814e40d8..pull/438656/head))
Merge: [`95608cbb69b3db67663e041aacdf47f1cab64fa0`](https://github.com/NixOS/nixpkgs/commit/95608cbb69b3db67663e041aacdf47f1cab64fa0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17345922688

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dependabot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dependabot-cli

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- dependabot-cli

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- dependabot-cli
