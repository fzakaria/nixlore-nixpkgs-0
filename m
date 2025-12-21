From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.mypy-boto3-*: updates
Date: Sun, 21 Dec 2025 21:05:20 +0000
Message-ID: <473081.c3679473945@nixpkgs.nixlore.dev>
In-Reply-To: <473081@nixpkgs.nixlore.dev>
References: <473081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473081#issuecomment-3679473945
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473081`
Commit: `1fffbfe1051d8f1b1b8f7909a9956bdaf6396dd0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 60 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-appstream
- python312Packages.mypy-boto3-appstream.dist
- python312Packages.mypy-boto3-cleanrooms
- python312Packages.mypy-boto3-cleanrooms.dist
- python312Packages.mypy-boto3-connect
- python312Packages.mypy-boto3-connect.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-ecr
- python312Packages.mypy-boto3-ecr.dist
- python312Packages.mypy-boto3-ecs
- python312Packages.mypy-boto3-ecs.dist
- python312Packages.mypy-boto3-emr-serverless
- python312Packages.mypy-boto3-emr-serverless.dist
- python312Packages.mypy-boto3-iot
- python312Packages.mypy-boto3-iot.dist
- python312Packages.mypy-boto3-opensearch
- python312Packages.mypy-boto3-opensearch.dist
- python312Packages.mypy-boto3-sesv2
- python312Packages.mypy-boto3-sesv2.dist
- python312Packages.mypy-boto3-ssm-sap
- python312Packages.mypy-boto3-ssm-sap.dist
- python312Packages.mypy-boto3-workspaces-web
- python312Packages.mypy-boto3-workspaces-web.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-appstream
- python313Packages.mypy-boto3-appstream.dist
- python313Packages.mypy-boto3-cleanrooms
- python313Packages.mypy-boto3-cleanrooms.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-ecr
- python313Packages.mypy-boto3-ecr.dist
- python313Packages.mypy-boto3-ecs
- python313Packages.mypy-boto3-ecs.dist
- python313Packages.mypy-boto3-emr-serverless
- python313Packages.mypy-boto3-emr-serverless.dist
- python313Packages.mypy-boto3-iot
- python313Packages.mypy-boto3-iot.dist
- python313Packages.mypy-boto3-opensearch
- python313Packages.mypy-boto3-opensearch.dist
- python313Packages.mypy-boto3-sesv2
- python313Packages.mypy-boto3-sesv2.dist
- python313Packages.mypy-boto3-ssm-sap
- python313Packages.mypy-boto3-ssm-sap.dist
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
