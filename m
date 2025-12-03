From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.mypy-boto3-*: updates
Date: Wed, 03 Dec 2025 11:55:22 +0000
Message-ID: <467456.c3606505843@nixpkgs.nixlore.dev>
In-Reply-To: <467456@nixpkgs.nixlore.dev>
References: <467456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467456#issuecomment-3606505843
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467456`
Commit: `be01e1b261180554c127db5df60f3a198b4dc783`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 64 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-ce
- python312Packages.mypy-boto3-ce.dist
- python312Packages.mypy-boto3-fsx
- python312Packages.mypy-boto3-fsx.dist
- python312Packages.mypy-boto3-guardduty
- python312Packages.mypy-boto3-guardduty.dist
- python312Packages.mypy-boto3-lambda
- python312Packages.mypy-boto3-lambda.dist
- python312Packages.mypy-boto3-logs
- python312Packages.mypy-boto3-logs.dist
- python312Packages.mypy-boto3-opensearch
- python312Packages.mypy-boto3-opensearch.dist
- python312Packages.mypy-boto3-opensearchserverless
- python312Packages.mypy-boto3-opensearchserverless.dist
- python312Packages.mypy-boto3-rds
- python312Packages.mypy-boto3-rds.dist
- python312Packages.mypy-boto3-s3
- python312Packages.mypy-boto3-s3.dist
- python312Packages.mypy-boto3-s3control
- python312Packages.mypy-boto3-s3control.dist
- python312Packages.mypy-boto3-sagemaker
- python312Packages.mypy-boto3-sagemaker.dist
- python312Packages.mypy-boto3-savingsplans
- python312Packages.mypy-boto3-savingsplans.dist
- python312Packages.mypy-boto3-securityhub
- python312Packages.mypy-boto3-securityhub.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-ce
- python313Packages.mypy-boto3-ce.dist
- python313Packages.mypy-boto3-fsx
- python313Packages.mypy-boto3-fsx.dist
- python313Packages.mypy-boto3-guardduty
- python313Packages.mypy-boto3-guardduty.dist
- python313Packages.mypy-boto3-lambda
- python313Packages.mypy-boto3-lambda.dist
- python313Packages.mypy-boto3-logs
- python313Packages.mypy-boto3-logs.dist
- python313Packages.mypy-boto3-opensearch
- python313Packages.mypy-boto3-opensearch.dist
- python313Packages.mypy-boto3-opensearchserverless
- python313Packages.mypy-boto3-opensearchserverless.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python313Packages.mypy-boto3-s3
- python313Packages.mypy-boto3-s3.dist
- python313Packages.mypy-boto3-s3control
- python313Packages.mypy-boto3-s3control.dist
- python313Packages.mypy-boto3-sagemaker
- python313Packages.mypy-boto3-sagemaker.dist
- python313Packages.mypy-boto3-savingsplans
- python313Packages.mypy-boto3-savingsplans.dist
- python313Packages.mypy-boto3-securityhub
- python313Packages.mypy-boto3-securityhub.dist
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
