From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.mypy-boto3-*: updates
Date: Wed, 26 Nov 2025 13:34:02 +0000
Message-ID: <465259.c3581349863@nixpkgs.nixlore.dev>
In-Reply-To: <465259@nixpkgs.nixlore.dev>
References: <465259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465259#issuecomment-3581349863
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465259`
Commit: `c8b640cf39df4382776136eb27f732658c4444ef`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 28 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-network-firewall
- python312Packages.mypy-boto3-network-firewall.dist
- python312Packages.mypy-boto3-organizations
- python312Packages.mypy-boto3-organizations.dist
- python312Packages.mypy-boto3-route53
- python312Packages.mypy-boto3-route53.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-network-firewall
- python313Packages.mypy-boto3-network-firewall.dist
- python313Packages.mypy-boto3-organizations
- python313Packages.mypy-boto3-organizations.dist
- python313Packages.mypy-boto3-route53
- python313Packages.mypy-boto3-route53.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding 'samcli/vendor/serverlessrepo/publish.py'
adding 'aws_sam_cli-1.143.0.dist-info/METADATA'
adding 'aws_sam_cli-1.143.0.dist-info/WHEEL'
adding 'aws_sam_cli-1.143.0.dist-info/entry_points.txt'
adding 'aws_sam_cli-1.143.0.dist-info/top_level.txt'
adding 'aws_sam_cli-1.143.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1
  - aws-lambda-builders==1.57.0 not satisfied by version 1.58.0</pre>
