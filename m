From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.mypy-boto3-*: updates
Date: Thu, 18 Dec 2025 10:38:16 +0000
Message-ID: <471918.c3669622434@nixpkgs.nixlore.dev>
In-Reply-To: <471918@nixpkgs.nixlore.dev>
References: <471918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471918#issuecomment-3669622434
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471918`
Commit: `fd8651e6616862e9a8308160434c3e08b803ea23`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 40 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-guardduty
- python312Packages.mypy-boto3-guardduty.dist
- python312Packages.mypy-boto3-kafkaconnect
- python312Packages.mypy-boto3-kafkaconnect.dist
- python312Packages.mypy-boto3-mediaconvert
- python312Packages.mypy-boto3-mediaconvert.dist
- python312Packages.mypy-boto3-mediapackagev2
- python312Packages.mypy-boto3-mediapackagev2.dist
- python312Packages.mypy-boto3-payment-cryptography
- python312Packages.mypy-boto3-payment-cryptography-data
- python312Packages.mypy-boto3-payment-cryptography-data.dist
- python312Packages.mypy-boto3-payment-cryptography.dist
- python312Packages.mypy-boto3-sagemaker
- python312Packages.mypy-boto3-sagemaker.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-guardduty
- python313Packages.mypy-boto3-guardduty.dist
- python313Packages.mypy-boto3-kafkaconnect
- python313Packages.mypy-boto3-kafkaconnect.dist
- python313Packages.mypy-boto3-mediaconvert
- python313Packages.mypy-boto3-mediaconvert.dist
- python313Packages.mypy-boto3-mediapackagev2
- python313Packages.mypy-boto3-mediapackagev2.dist
- python313Packages.mypy-boto3-payment-cryptography
- python313Packages.mypy-boto3-payment-cryptography-data
- python313Packages.mypy-boto3-payment-cryptography-data.dist
- python313Packages.mypy-boto3-payment-cryptography.dist
- python313Packages.mypy-boto3-sagemaker
- python313Packages.mypy-boto3-sagemaker.dist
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
