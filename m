From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python312Packages.mypy-boto3-*: updates
Date: Tue, 11 Nov 2025 14:03:23 +0000
Message-ID: <460595.c3517080515@nixpkgs.nixlore.dev>
In-Reply-To: <460595@nixpkgs.nixlore.dev>
References: <460595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460595#issuecomment-3517080515
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460595`
Commit: `cfe1a3f63996925f376e91eea6dacc19ca755ed9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 56 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-acm-pca
- python312Packages.mypy-boto3-acm-pca.dist
- python312Packages.mypy-boto3-appstream
- python312Packages.mypy-boto3-appstream.dist
- python312Packages.mypy-boto3-backup
- python312Packages.mypy-boto3-backup.dist
- python312Packages.mypy-boto3-braket
- python312Packages.mypy-boto3-braket.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-guardduty
- python312Packages.mypy-boto3-guardduty.dist
- python312Packages.mypy-boto3-iam
- python312Packages.mypy-boto3-iam.dist
- python312Packages.mypy-boto3-kafka
- python312Packages.mypy-boto3-kafka.dist
- python312Packages.mypy-boto3-sts
- python312Packages.mypy-boto3-sts.dist
- python312Packages.mypy-boto3-verifiedpermissions
- python312Packages.mypy-boto3-verifiedpermissions.dist
- python312Packages.mypy-boto3-wafv2
- python312Packages.mypy-boto3-wafv2.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-acm-pca
- python313Packages.mypy-boto3-acm-pca.dist
- python313Packages.mypy-boto3-appstream
- python313Packages.mypy-boto3-appstream.dist
- python313Packages.mypy-boto3-backup
- python313Packages.mypy-boto3-backup.dist
- python313Packages.mypy-boto3-braket
- python313Packages.mypy-boto3-braket.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-guardduty
- python313Packages.mypy-boto3-guardduty.dist
- python313Packages.mypy-boto3-iam
- python313Packages.mypy-boto3-iam.dist
- python313Packages.mypy-boto3-kafka
- python313Packages.mypy-boto3-kafka.dist
- python313Packages.mypy-boto3-sts
- python313Packages.mypy-boto3-sts.dist
- python313Packages.mypy-boto3-verifiedpermissions
- python313Packages.mypy-boto3-verifiedpermissions.dist
- python313Packages.mypy-boto3-wafv2
- python313Packages.mypy-boto3-wafv2.dist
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
