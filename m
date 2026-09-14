From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-llms-openai: 0.9.0 -> 0.9.1
Date: Mon, 14 Sep 2026 15:33:19 +0000
Message-ID: <561141.c5666486295@nixpkgs.nixlore.dev>
In-Reply-To: <561141@nixpkgs.nixlore.dev>
References: <561141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561141#issuecomment-5666486295
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561141`
Commit: `ddb5836a20c3c87f0e02076485c74d2cfdfe75c8`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-cli
- python313Packages.llama-index
- paperless-ngx

  ✅ 2 packages built:

- python314Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai

---

python314Packages.llama-index-cli
<pre>unpacking source archive /nix/store/z62p0c8mgkjyfps8lj64pd6nsfjqshhg-llama_index_cli-0.5.7.tar.gz
source root is llama_index_cli-0.5.7
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;llama_index_cli-0.5.7/pyproject.toml&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_cli-0.5.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_cli-0.5.7-py3-none-any.whl
  - llama-index-llms-openai&lt;0.8,&gt;=0.7.0 not satisfied by version 0.8.1</pre>

python314Packages.llama-index-llms-openai-like
<pre>unpacking source archive /nix/store/ixc7z2fvg30ga9fjaj8j5r7di4q9jdh4-llama_index_llms_openai_like-0.7.2.tar.gz
source root is llama_index_llms_openai_like-0.7.2
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;llama_index_llms_openai_like-0.7.2/pyproject.toml&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_llms_openai_like-0.7.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_llms_openai_like-0.7.2-py3-none-any.whl
  - llama-index-llms-openai&lt;0.8,&gt;=0.7.0 not satisfied by version 0.8.1</pre>
