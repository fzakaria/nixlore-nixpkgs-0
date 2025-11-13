From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python312Packages.mypy-boto3-*: updates
Date: Thu, 13 Nov 2025 21:14:48 +0000
Message-ID: <461026.c3529740042@nixpkgs.nixlore.dev>
In-Reply-To: <461026@nixpkgs.nixlore.dev>
References: <461026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461026#issuecomment-3529740042
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461026`
Commit: `a4e5edf0aa6e2dcf57f3fec5100e5ebe4baccf5d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 72 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-amp
- python312Packages.mypy-boto3-amp.dist
- python312Packages.mypy-boto3-batch
- python312Packages.mypy-boto3-batch.dist
- python312Packages.mypy-boto3-cloudformation
- python312Packages.mypy-boto3-cloudformation.dist
- python312Packages.mypy-boto3-connect
- python312Packages.mypy-boto3-connect.dist
- python312Packages.mypy-boto3-dms
- python312Packages.mypy-boto3-dms.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-ecr
- python312Packages.mypy-boto3-ecr.dist
- python312Packages.mypy-boto3-elbv2
- python312Packages.mypy-boto3-elbv2.dist
- python312Packages.mypy-boto3-iotwireless
- python312Packages.mypy-boto3-iotwireless.dist
- python312Packages.mypy-boto3-mediaconvert
- python312Packages.mypy-boto3-mediaconvert.dist
- python312Packages.mypy-boto3-medical-imaging
- python312Packages.mypy-boto3-medical-imaging.dist
- python312Packages.mypy-boto3-rds
- python312Packages.mypy-boto3-rds.dist
- python312Packages.mypy-boto3-redshift
- python312Packages.mypy-boto3-redshift.dist
- python312Packages.mypy-boto3-sagemaker
- python312Packages.mypy-boto3-sagemaker.dist
- python312Packages.mypy-boto3-workspaces-web
- python312Packages.mypy-boto3-workspaces-web.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-amp
- python313Packages.mypy-boto3-amp.dist
- python313Packages.mypy-boto3-batch
- python313Packages.mypy-boto3-batch.dist
- python313Packages.mypy-boto3-cloudformation
- python313Packages.mypy-boto3-cloudformation.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-dms
- python313Packages.mypy-boto3-dms.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-ecr
- python313Packages.mypy-boto3-ecr.dist
- python313Packages.mypy-boto3-elbv2
- python313Packages.mypy-boto3-elbv2.dist
- python313Packages.mypy-boto3-iotwireless
- python313Packages.mypy-boto3-iotwireless.dist
- python313Packages.mypy-boto3-mediaconvert
- python313Packages.mypy-boto3-mediaconvert.dist
- python313Packages.mypy-boto3-medical-imaging
- python313Packages.mypy-boto3-medical-imaging.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python313Packages.mypy-boto3-redshift
- python313Packages.mypy-boto3-redshift.dist
- python313Packages.mypy-boto3-sagemaker
- python313Packages.mypy-boto3-sagemaker.dist
- python313Packages.mypy-boto3-workspaces-web
- python313Packages.mypy-boto3-workspaces-web.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1
  - aws-lambda-builders==1.57.0 not satisfied by version 1.58.0</pre>
