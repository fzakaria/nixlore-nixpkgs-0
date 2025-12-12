From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python312Packages.mypy-boto3-*: updates
Date: Fri, 12 Dec 2025 08:04:02 +0000
Message-ID: <470087.c3645374143@nixpkgs.nixlore.dev>
In-Reply-To: <470087@nixpkgs.nixlore.dev>
References: <470087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470087#issuecomment-3645374143
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470087`
Commit: `bcaded1354ba549b5a49ea1d1ad0d5dee26eaf1d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 96 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-account
- python312Packages.mypy-boto3-account.dist
- python312Packages.mypy-boto3-appsync
- python312Packages.mypy-boto3-appsync.dist
- python312Packages.mypy-boto3-billingconductor
- python312Packages.mypy-boto3-billingconductor.dist
- python312Packages.mypy-boto3-ce
- python312Packages.mypy-boto3-ce.dist
- python312Packages.mypy-boto3-cloudwatch
- python312Packages.mypy-boto3-cloudwatch.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-guardduty
- python312Packages.mypy-boto3-guardduty.dist
- python312Packages.mypy-boto3-identitystore
- python312Packages.mypy-boto3-identitystore.dist
- python312Packages.mypy-boto3-ivs-realtime
- python312Packages.mypy-boto3-ivs-realtime.dist
- python312Packages.mypy-boto3-lambda
- python312Packages.mypy-boto3-lambda.dist
- python312Packages.mypy-boto3-mgn
- python312Packages.mypy-boto3-mgn.dist
- python312Packages.mypy-boto3-opensearch
- python312Packages.mypy-boto3-opensearch.dist
- python312Packages.mypy-boto3-organizations
- python312Packages.mypy-boto3-organizations.dist
- python312Packages.mypy-boto3-quicksight
- python312Packages.mypy-boto3-quicksight.dist
- python312Packages.mypy-boto3-rds
- python312Packages.mypy-boto3-rds.dist
- python312Packages.mypy-boto3-redshift-serverless
- python312Packages.mypy-boto3-redshift-serverless.dist
- python312Packages.mypy-boto3-rolesanywhere
- python312Packages.mypy-boto3-rolesanywhere.dist
- python312Packages.mypy-boto3-route53
- python312Packages.mypy-boto3-route53.dist
- python312Packages.mypy-boto3-secretsmanager
- python312Packages.mypy-boto3-secretsmanager.dist
- python312Packages.mypy-boto3-sesv2
- python312Packages.mypy-boto3-sesv2.dist
- python312Packages.mypy-boto3-signer
- python312Packages.mypy-boto3-signer.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-account
- python313Packages.mypy-boto3-account.dist
- python313Packages.mypy-boto3-appsync
- python313Packages.mypy-boto3-appsync.dist
- python313Packages.mypy-boto3-billingconductor
- python313Packages.mypy-boto3-billingconductor.dist
- python313Packages.mypy-boto3-ce
- python313Packages.mypy-boto3-ce.dist
- python313Packages.mypy-boto3-cloudwatch
- python313Packages.mypy-boto3-cloudwatch.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-guardduty
- python313Packages.mypy-boto3-guardduty.dist
- python313Packages.mypy-boto3-identitystore
- python313Packages.mypy-boto3-identitystore.dist
- python313Packages.mypy-boto3-ivs-realtime
- python313Packages.mypy-boto3-ivs-realtime.dist
- python313Packages.mypy-boto3-lambda
- python313Packages.mypy-boto3-lambda.dist
- python313Packages.mypy-boto3-mgn
- python313Packages.mypy-boto3-mgn.dist
- python313Packages.mypy-boto3-opensearch
- python313Packages.mypy-boto3-opensearch.dist
- python313Packages.mypy-boto3-organizations
- python313Packages.mypy-boto3-organizations.dist
- python313Packages.mypy-boto3-quicksight
- python313Packages.mypy-boto3-quicksight.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python313Packages.mypy-boto3-redshift-serverless
- python313Packages.mypy-boto3-redshift-serverless.dist
- python313Packages.mypy-boto3-rolesanywhere
- python313Packages.mypy-boto3-rolesanywhere.dist
- python313Packages.mypy-boto3-route53
- python313Packages.mypy-boto3-route53.dist
- python313Packages.mypy-boto3-secretsmanager
- python313Packages.mypy-boto3-secretsmanager.dist
- python313Packages.mypy-boto3-sesv2
- python313Packages.mypy-boto3-sesv2.dist
- python313Packages.mypy-boto3-signer
- python313Packages.mypy-boto3-signer.dist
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
