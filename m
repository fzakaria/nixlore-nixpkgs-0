From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulumi:_3.253.0_=E2=86=92_3.255.0?=
Date: Wed, 29 Jul 2026 12:39:22 +0000
Message-ID: <547072.c5117853531@nixpkgs.nixlore.dev>
In-Reply-To: <547072@nixpkgs.nixlore.dev>
References: <547072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547072#issuecomment-5117853531
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547072`
Commit: `9fce433ffc4bcedd0298f6360933448df956f03b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pulumi

  :white_check_mark: 16 packages built:

- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-aws-native
- python314Packages.pulumi-azure-native
- python314Packages.pulumi-command
- python314Packages.pulumi-hcloud
- python314Packages.pulumi-kubernetes
- python314Packages.pulumi-linode
- python314Packages.pulumi-random
- python314Packages.pulumiverse-talos

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pulumi

  :white_check_mark: 16 packages built:

- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-aws-native
- python314Packages.pulumi-azure-native
- python314Packages.pulumi-command
- python314Packages.pulumi-hcloud
- python314Packages.pulumi-kubernetes
- python314Packages.pulumi-linode
- python314Packages.pulumi-random
- python314Packages.pulumiverse-talos

---

pulumi
<pre>Res: 2026-07-29 12:37:31 +0000 UTC
--- FAIL: TestShareEncryptedLogIntegration (0.00s)
    environment.go:89: Created new test environment:  /build/test-env2655842263
    environment.go:228: error locating pulumi binary from path: exec: &quot;pulumi&quot;: executable file not found in $PATH
    environment.go:228: Running command pulumi login --cloud-url file:///build/test-env2655842263
    share_test.go:64: Run Error: exec: &quot;pulumi&quot;: executable file not found in $PATH
    share_test.go:64: STDOUT:
    share_test.go:64: STDERR:
    share_test.go:64: Ran command pulumi args [login --cloud-url file:///build/test-env2655842263] and expected success. Instead got failure.
--- FAIL: TestShareGzipLogIntegration (0.00s)
    environment.go:89: Created new test environment:  /build/test-env766815352
    environment.go:228: error locating pulumi binary from path: exec: &quot;pulumi&quot;: executable file not found in $PATH
    environment.go:228: Running command pulumi logs share /build/test-env766815352/test-20260401T120000.log
    share_test.go:42: Run Error: exec: &quot;pulumi&quot;: executable file not found in $PATH
    share_test.go:42: STDOUT:
    share_test.go:42: STDERR:
    share_test.go:42: Ran command pulumi args [logs share /build/test-env766815352/test-20260401T120000.log] and expected success. Instead got failure.
FAIL
FAIL	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/logs	0.176s
FAIL</pre>
