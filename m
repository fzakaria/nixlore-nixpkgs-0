From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.mypy-boto3-*: updates
Date: Tue, 16 Dec 2025 11:58:20 +0000
Message-ID: <471305.c3660165473@nixpkgs.nixlore.dev>
In-Reply-To: <471305@nixpkgs.nixlore.dev>
References: <471305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471305#issuecomment-3660165473
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471305`
Commit: `1f77e0c2cb52e68e1bdaac8bab838bca3f379219`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 52 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-connect
- python312Packages.mypy-boto3-connect.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-entityresolution
- python312Packages.mypy-boto3-entityresolution.dist
- python312Packages.mypy-boto3-glacier
- python312Packages.mypy-boto3-glacier.dist
- python312Packages.mypy-boto3-health
- python312Packages.mypy-boto3-health.dist
- python312Packages.mypy-boto3-logs
- python312Packages.mypy-boto3-logs.dist
- python312Packages.mypy-boto3-mediatailor
- python312Packages.mypy-boto3-mediatailor.dist
- python312Packages.mypy-boto3-route53resolver
- python312Packages.mypy-boto3-route53resolver.dist
- python312Packages.mypy-boto3-s3
- python312Packages.mypy-boto3-s3.dist
- python312Packages.mypy-boto3-service-quotas
- python312Packages.mypy-boto3-service-quotas.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-entityresolution
- python313Packages.mypy-boto3-entityresolution.dist
- python313Packages.mypy-boto3-glacier
- python313Packages.mypy-boto3-glacier.dist
- python313Packages.mypy-boto3-health
- python313Packages.mypy-boto3-health.dist
- python313Packages.mypy-boto3-logs
- python313Packages.mypy-boto3-logs.dist
- python313Packages.mypy-boto3-mediatailor
- python313Packages.mypy-boto3-mediatailor.dist
- python313Packages.mypy-boto3-route53resolver
- python313Packages.mypy-boto3-route53resolver.dist
- python313Packages.mypy-boto3-s3
- python313Packages.mypy-boto3-s3.dist
- python313Packages.mypy-boto3-service-quotas
- python313Packages.mypy-boto3-service-quotas.dist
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
