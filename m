From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.268.0 -> 3.273.0
Date: Sun, 25 Oct 2026 09:07:03 +0000
Message-ID: <577415.c6395750069@nixpkgs.nixlore.dev>
In-Reply-To: <577415@nixpkgs.nixlore.dev>
References: <577415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577415#issuecomment-6395750069
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577415`
Commit: `915c61b07e595975ed0f42b3520ffb28bab95db4`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- pulumiPackages.pulumi-bun
- pulumi

  ✅ 15 packages built:

- pulumiPackages.pulumi-python
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-go
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-azure-native
- python314Packages.pulumi-hcloud
- python314Packages.pulumi-command
- python314Packages.pulumi-aws-native
- python314Packages.pulumi-aws
- python314Packages.pulumi-linode
- python314Packages.pulumi-random
- python314Packages.pulumiverse-talos
- python314Packages.pulumi-kubernetes

---

pulumi
<pre>ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/insights	0.889s
ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/logs	0.943s
ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/markdown	0.325s
ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/metadata	1.149s
ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/metadata/hgutil	0.354s
ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/neo	4.908s
ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/neo/acp	0.273s
ok  	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/neo/tools	1.234s
--- FAIL: TestWatchRemovalError (0.00s)
    --- FAIL: TestWatchRemovalError/disabled (0.00s)
        watch_test.go:46:
            	Error Trace:	/private/tmp/nix-build-pulumi-3.271.0.drv-0/pulumi/pkg/cmd/pulumi/operations/watch_test.go:46
            	Error:      	Target error should be in err chain:
            	            	expected: &quot;no project file found&quot;
            	            	in chain: &quot;PULUMI_ACCESS_TOKEN must be set for login during non-interactive CLI sessions&quot;
            	Test:       	TestWatchRemovalError/disabled
warning: configuration of provider urn:pulumi:stack::project::pulumi:providers:pkg::prov is not known during the preview and has been omitted from the import file, fill it in before importing: region
FAIL
FAIL	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/operations	0.957s
FAIL</pre>
