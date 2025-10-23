From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.types-awscrt: 0.28.1 -> 0.28.2
Date: Thu, 23 Oct 2025 15:42:14 +0000
Message-ID: <454926.c3437724686@nixpkgs.nixlore.dev>
In-Reply-To: <454926@nixpkgs.nixlore.dev>
References: <454926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454926#issuecomment-3437724686
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454926`
Commit: [`c4744541bb81971f1165d96d45645203535d0c5b`](https://github.com/NixOS/nixpkgs/commit/c4744541bb81971f1165d96d45645203535d0c5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4744541bb81971f1165d96d45645203535d0c5b..pull/454926/head))
Merge: [`bd10070b77d92387aa573ff06268fd7bbb20f55c`](https://github.com/NixOS/nixpkgs/commit/bd10070b77d92387aa573ff06268fd7bbb20f55c)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18752605582

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 16 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python312Packages.types-awscrt
- python312Packages.types-awscrt.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python313Packages.types-awscrt
- python313Packages.types-awscrt.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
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
  - click==8.1.8 not satisfied by version 8.2.1</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 16 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python312Packages.types-awscrt
- python312Packages.types-awscrt.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python313Packages.types-awscrt
- python313Packages.types-awscrt.dist

---

Error logs: `aarch64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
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
  - click==8.1.8 not satisfied by version 8.2.1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 16 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python312Packages.types-awscrt
- python312Packages.types-awscrt.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python313Packages.types-awscrt
- python313Packages.types-awscrt.dist

---

Error logs: `x86_64-darwin`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-12784-855431155/source/dist /nix/build/nix-12784-855431155/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/nix/build/nix-12784-855431155/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 16 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python312Packages.types-awscrt
- python312Packages.types-awscrt.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python313Packages.types-awscrt
- python313Packages.types-awscrt.dist

---

Error logs: `aarch64-darwin`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-22692-1314942235/source/dist /nix/build/nix-22692-1314942235/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/nix/build/nix-22692-1314942235/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1</pre>
