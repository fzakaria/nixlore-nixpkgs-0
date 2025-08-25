From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python312Packages.mypy-boto3-*: updates
Date: Mon, 25 Aug 2025 15:02:11 +0000
Message-ID: <436796.c3220650716@nixpkgs.nixlore.dev>
In-Reply-To: <436796@nixpkgs.nixlore.dev>
References: <436796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436796#issuecomment-3220650716
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436796`
Commit: `149b9a5a980cba69760eceb0f71d31d1ae16882c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 80 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.mypy-boto3-clouddirectory
- python312Packages.mypy-boto3-clouddirectory.dist
- python312Packages.mypy-boto3-cognito-sync
- python312Packages.mypy-boto3-cognito-sync.dist
- python312Packages.mypy-boto3-docdb
- python312Packages.mypy-boto3-docdb.dist
- python312Packages.mypy-boto3-elb
- python312Packages.mypy-boto3-elb.dist
- python312Packages.mypy-boto3-healthlake
- python312Packages.mypy-boto3-healthlake.dist
- python312Packages.mypy-boto3-iotanalytics
- python312Packages.mypy-boto3-iotanalytics.dist
- python312Packages.mypy-boto3-macie2
- python312Packages.mypy-boto3-macie2.dist
- python312Packages.mypy-boto3-marketplacecommerceanalytics
- python312Packages.mypy-boto3-marketplacecommerceanalytics.dist
- python312Packages.mypy-boto3-medialive
- python312Packages.mypy-boto3-medialive.dist
- python312Packages.mypy-boto3-memorydb
- python312Packages.mypy-boto3-memorydb.dist
- python312Packages.mypy-boto3-proton
- python312Packages.mypy-boto3-proton.dist
- python312Packages.mypy-boto3-qldb
- python312Packages.mypy-boto3-qldb.dist
- python312Packages.mypy-boto3-rds
- python312Packages.mypy-boto3-rds.dist
- python312Packages.mypy-boto3-route53-recovery-readiness
- python312Packages.mypy-boto3-route53-recovery-readiness.dist
- python312Packages.mypy-boto3-sagemaker
- python312Packages.mypy-boto3-sagemaker-a2i-runtime
- python312Packages.mypy-boto3-sagemaker-a2i-runtime.dist
- python312Packages.mypy-boto3-sagemaker.dist
- python312Packages.mypy-boto3-simspaceweaver
- python312Packages.mypy-boto3-simspaceweaver.dist
- python312Packages.mypy-boto3-synthetics
- python312Packages.mypy-boto3-synthetics.dist
- python312Packages.mypy-boto3-wafv2
- python312Packages.mypy-boto3-wafv2.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-clouddirectory
- python313Packages.mypy-boto3-clouddirectory.dist
- python313Packages.mypy-boto3-cognito-sync
- python313Packages.mypy-boto3-cognito-sync.dist
- python313Packages.mypy-boto3-docdb
- python313Packages.mypy-boto3-docdb.dist
- python313Packages.mypy-boto3-elb
- python313Packages.mypy-boto3-elb.dist
- python313Packages.mypy-boto3-healthlake
- python313Packages.mypy-boto3-healthlake.dist
- python313Packages.mypy-boto3-iotanalytics
- python313Packages.mypy-boto3-iotanalytics.dist
- python313Packages.mypy-boto3-macie2
- python313Packages.mypy-boto3-macie2.dist
- python313Packages.mypy-boto3-marketplacecommerceanalytics
- python313Packages.mypy-boto3-marketplacecommerceanalytics.dist
- python313Packages.mypy-boto3-medialive
- python313Packages.mypy-boto3-medialive.dist
- python313Packages.mypy-boto3-memorydb
- python313Packages.mypy-boto3-memorydb.dist
- python313Packages.mypy-boto3-proton
- python313Packages.mypy-boto3-proton.dist
- python313Packages.mypy-boto3-qldb
- python313Packages.mypy-boto3-qldb.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python313Packages.mypy-boto3-route53-recovery-readiness
- python313Packages.mypy-boto3-route53-recovery-readiness.dist
- python313Packages.mypy-boto3-sagemaker
- python313Packages.mypy-boto3-sagemaker-a2i-runtime
- python313Packages.mypy-boto3-sagemaker-a2i-runtime.dist
- python313Packages.mypy-boto3-sagemaker.dist
- python313Packages.mypy-boto3-simspaceweaver
- python313Packages.mypy-boto3-simspaceweaver.dist
- python313Packages.mypy-boto3-synthetics
- python313Packages.mypy-boto3-synthetics.dist
- python313Packages.mypy-boto3-wafv2
- python313Packages.mypy-boto3-wafv2.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding 'samcli/vendor/serverlessrepo/parser.py'
adding 'samcli/vendor/serverlessrepo/publish.py'
adding 'aws_sam_cli-1.135.0.dist-info/METADATA'
adding 'aws_sam_cli-1.135.0.dist-info/WHEEL'
adding 'aws_sam_cli-1.135.0.dist-info/entry_points.txt'
adding 'aws_sam_cli-1.135.0.dist-info/top_level.txt'
adding 'aws_sam_cli-1.135.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.135.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.135.0...OK
Repacking wheel as ./aws_sam_cli-1.135.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.135.0-py3-none-any.whl
  - aws-lambda-builders==1.53.0 not satisfied by version 1.56.0</pre>
