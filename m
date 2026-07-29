From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulumi:_3.253.0_=E2=86=92_3.255.0?=
Date: Wed, 29 Jul 2026 12:54:41 +0000
Message-ID: <547072.c5118023330@nixpkgs.nixlore.dev>
In-Reply-To: <547072@nixpkgs.nixlore.dev>
References: <547072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547072#issuecomment-5118023330
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547072`
Commit: `02177fdecb621cc0ad47056b81ed7bdbe4ddfe5d`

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

pulumi
<pre>            	Error Trace:	/build/pulumi/pkg/cmd/pulumi/templates/project_templates_test.go:308
            	Error:      	Received unexpected error:
            	            	cloning templates repo: http transport: Get &quot;https://github.com/pulumi/templates-policy.git/info/refs?service=git-upload-pack&quot;: dial tcp: lookup github.com on [::1]:53: read udp [::1]:43442-&gt;[::1]:53: read: connection refused
            	Test:       	TestRetrieveStandardTemplate/TemplateKindPolicyPack
--- FAIL: TestRetrieveHttpsTemplate (0.00s)
    --- FAIL: TestRetrieveHttpsTemplate/TemplateKindPulumiProject (0.00s)
        project_templates_test.go:351:
            	Error Trace:	/build/pulumi/pkg/cmd/pulumi/templates/project_templates_test.go:351
            	Error:      	Received unexpected error:
            	            	failed to retrieve git folder: failed to get git ref: http transport: Get &quot;https://github.com/pulumi/pulumi.git/info/refs?service=git-upload-pack&quot;: dial tcp: lookup github.com on [::1]:53: read udp [::1]:46834-&gt;[::1]:53: read: connection refused
            	Test:       	TestRetrieveHttpsTemplate/TemplateKindPulumiProject
    --- FAIL: TestRetrieveHttpsTemplate/TemplateKindPolicyPack (0.00s)
        project_templates_test.go:351:
            	Error Trace:	/build/pulumi/pkg/cmd/pulumi/templates/project_templates_test.go:351
            	Error:      	Received unexpected error:
            	            	failed to retrieve git folder: failed to get git ref: http transport: Get &quot;https://github.com/pulumi/pulumi.git/info/refs?service=git-upload-pack&quot;: dial tcp: lookup github.com on [::1]:53: read udp [::1]:57735-&gt;[::1]:53: read: connection refused
            	Test:       	TestRetrieveHttpsTemplate/TemplateKindPolicyPack
FAIL
FAIL	github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/templates	0.162s
FAIL</pre>
