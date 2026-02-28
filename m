From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.mypy-boto3-backup-*: updates
Date: Sat, 28 Feb 2026 08:10:22 +0000
Message-ID: <495012.c3976641249@nixpkgs.nixlore.dev>
In-Reply-To: <495012@nixpkgs.nixlore.dev>
References: <495012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495012#issuecomment-3976641249
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495012`
Commit: `fd70377248be99c2d1d3866878a562aee1adae64`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 52 packages built:

- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-backup-gateway
- python313Packages.mypy-boto3-backup-gateway.dist
- python313Packages.mypy-boto3-batch
- python313Packages.mypy-boto3-batch.dist
- python313Packages.mypy-boto3-cognito-idp
- python313Packages.mypy-boto3-cognito-idp.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-customer-profiles
- python313Packages.mypy-boto3-customer-profiles.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-ecs
- python313Packages.mypy-boto3-ecs.dist
- python313Packages.mypy-boto3-health
- python313Packages.mypy-boto3-health.dist
- python313Packages.mypy-boto3-marketplace-entitlement
- python313Packages.mypy-boto3-marketplace-entitlement.dist
- python313Packages.mypy-boto3-meteringmarketplace
- python313Packages.mypy-boto3-meteringmarketplace.dist
- python313Packages.mypy-boto3-ram
- python313Packages.mypy-boto3-ram.dist
- python313Packages.mypy-boto3-securityhub
- python313Packages.mypy-boto3-securityhub.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.mypy-boto3-backup-gateway
- python314Packages.mypy-boto3-backup-gateway.dist
- python314Packages.mypy-boto3-batch
- python314Packages.mypy-boto3-batch.dist
- python314Packages.mypy-boto3-cognito-idp
- python314Packages.mypy-boto3-cognito-idp.dist
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-connect.dist
- python314Packages.mypy-boto3-customer-profiles
- python314Packages.mypy-boto3-customer-profiles.dist
- python314Packages.mypy-boto3-ec2
- python314Packages.mypy-boto3-ec2.dist
- python314Packages.mypy-boto3-ecs
- python314Packages.mypy-boto3-ecs.dist
- python314Packages.mypy-boto3-health
- python314Packages.mypy-boto3-health.dist
- python314Packages.mypy-boto3-marketplace-entitlement
- python314Packages.mypy-boto3-marketplace-entitlement.dist
- python314Packages.mypy-boto3-meteringmarketplace
- python314Packages.mypy-boto3-meteringmarketplace.dist
- python314Packages.mypy-boto3-ram
- python314Packages.mypy-boto3-ram.dist
- python314Packages.mypy-boto3-securityhub
- python314Packages.mypy-boto3-securityhub.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.153.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.153.1...OK
Repacking wheel as ./aws_sam_cli-1.153.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.153.1-py3-none-any.whl
  - ruamel-yaml~=0.18.16 not satisfied by version 0.19.1</pre>
