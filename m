From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python312Packages.mypy-boto3-*: updates
Date: Tue, 18 Nov 2025 22:49:18 +0000
Message-ID: <462869.c3549752057@nixpkgs.nixlore.dev>
In-Reply-To: <462869@nixpkgs.nixlore.dev>
References: <462869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462869#issuecomment-3549752057
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462869`
Commit: `6e952c17a7ea6eb01c92d25dd875d5b234264721`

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
- python312Packages.mypy-boto3-appstream
- python312Packages.mypy-boto3-appstream.dist
- python312Packages.mypy-boto3-backup
- python312Packages.mypy-boto3-backup.dist
- python312Packages.mypy-boto3-devicefarm
- python312Packages.mypy-boto3-devicefarm.dist
- python312Packages.mypy-boto3-dms
- python312Packages.mypy-boto3-dms.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-glue
- python312Packages.mypy-boto3-glue.dist
- python312Packages.mypy-boto3-guardduty
- python312Packages.mypy-boto3-guardduty.dist
- python312Packages.mypy-boto3-imagebuilder
- python312Packages.mypy-boto3-imagebuilder.dist
- python312Packages.mypy-boto3-lexv2-models
- python312Packages.mypy-boto3-lexv2-models.dist
- python312Packages.mypy-boto3-medialive
- python312Packages.mypy-boto3-medialive.dist
- python312Packages.mypy-boto3-mediapackagev2
- python312Packages.mypy-boto3-mediapackagev2.dist
- python312Packages.mypy-boto3-opensearch
- python312Packages.mypy-boto3-opensearch.dist
- python312Packages.mypy-boto3-route53resolver
- python312Packages.mypy-boto3-route53resolver.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-appstream
- python313Packages.mypy-boto3-appstream.dist
- python313Packages.mypy-boto3-backup
- python313Packages.mypy-boto3-backup.dist
- python313Packages.mypy-boto3-devicefarm
- python313Packages.mypy-boto3-devicefarm.dist
- python313Packages.mypy-boto3-dms
- python313Packages.mypy-boto3-dms.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-glue
- python313Packages.mypy-boto3-glue.dist
- python313Packages.mypy-boto3-guardduty
- python313Packages.mypy-boto3-guardduty.dist
- python313Packages.mypy-boto3-imagebuilder
- python313Packages.mypy-boto3-imagebuilder.dist
- python313Packages.mypy-boto3-lexv2-models
- python313Packages.mypy-boto3-lexv2-models.dist
- python313Packages.mypy-boto3-medialive
- python313Packages.mypy-boto3-medialive.dist
- python313Packages.mypy-boto3-mediapackagev2
- python313Packages.mypy-boto3-mediapackagev2.dist
- python313Packages.mypy-boto3-opensearch
- python313Packages.mypy-boto3-opensearch.dist
- python313Packages.mypy-boto3-route53resolver
- python313Packages.mypy-boto3-route53resolver.dist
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
