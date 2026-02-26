From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python312Packages.mypy-boto3-*: updates
Date: Thu, 26 Feb 2026 12:20:21 +0000
Message-ID: <493974.c3966267684@nixpkgs.nixlore.dev>
In-Reply-To: <493974@nixpkgs.nixlore.dev>
References: <493974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493974#issuecomment-3966267684
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493974`
Commit: `fe70230d921c95f87cab6c83b54c5d9bba3d47d6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 40 packages built:

- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-batch
- python313Packages.mypy-boto3-batch.dist
- python313Packages.mypy-boto3-cloudwatch
- python313Packages.mypy-boto3-cloudwatch.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-ecr
- python313Packages.mypy-boto3-ecr.dist
- python313Packages.mypy-boto3-es
- python313Packages.mypy-boto3-es.dist
- python313Packages.mypy-boto3-medialive
- python313Packages.mypy-boto3-medialive.dist
- python313Packages.mypy-boto3-neptune
- python313Packages.mypy-boto3-neptune.dist
- python313Packages.mypy-boto3-opensearch
- python313Packages.mypy-boto3-opensearch.dist
- python313Packages.mypy-boto3-wafv2
- python313Packages.mypy-boto3-wafv2.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.mypy-boto3-batch
- python314Packages.mypy-boto3-batch.dist
- python314Packages.mypy-boto3-cloudwatch
- python314Packages.mypy-boto3-cloudwatch.dist
- python314Packages.mypy-boto3-ec2
- python314Packages.mypy-boto3-ec2.dist
- python314Packages.mypy-boto3-ecr
- python314Packages.mypy-boto3-ecr.dist
- python314Packages.mypy-boto3-es
- python314Packages.mypy-boto3-es.dist
- python314Packages.mypy-boto3-medialive
- python314Packages.mypy-boto3-medialive.dist
- python314Packages.mypy-boto3-neptune
- python314Packages.mypy-boto3-neptune.dist
- python314Packages.mypy-boto3-opensearch
- python314Packages.mypy-boto3-opensearch.dist
- python314Packages.mypy-boto3-wafv2
- python314Packages.mypy-boto3-wafv2.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.153.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.153.1...OK
Repacking wheel as ./aws_sam_cli-1.153.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.153.1-py3-none-any.whl
  - ruamel-yaml~=0.18.16 not satisfied by version 0.19.1</pre>
