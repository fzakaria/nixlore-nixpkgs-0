From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix nix-env eval in cross
Date: Fri, 05 Dec 2025 16:36:58 +0000
Message-ID: <467887.c3617647888@nixpkgs.nixlore.dev>
In-Reply-To: <467887@nixpkgs.nixlore.dev>
References: <467887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467887#issuecomment-3617647888
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467887`
Commit: [`d613d20a13034c5483d03c52b014ca2dca0f46bf`](https://github.com/NixOS/nixpkgs/commit/d613d20a13034c5483d03c52b014ca2dca0f46bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d613d20a13034c5483d03c52b014ca2dca0f46bf..pull/467887/head))
Merge: [`27c14e77a22a7b3688a24491920f8c8bf2e3bc48`](https://github.com/NixOS/nixpkgs/commit/27c14e77a22a7b3688a24491920f8c8bf2e3bc48)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/19968626620

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- amazon-ssm-agent

---

Error logs: `aarch64-darwin`

amazon-ssm-agent
<pre>?   	github.com/aws/amazon-ssm-agent/agent/update/tester/common/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/update/tester/testcases	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/update/updater	16.197s
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil	0.054s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateconstants	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo	0.030s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest	0.025s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/bottlerocket	0.018s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/staticpie	0.019s
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util	3.602s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version/versiongenerator	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/versionutil	0.010s
FAIL
make: *** [makefile:424: --quick-integtest] Error 1</pre>
