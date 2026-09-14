From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-embeddings-openai: 0.6.0 -> 0.8.0
Date: Mon, 14 Sep 2026 15:25:27 +0000
Message-ID: <560017.c5666377334@nixpkgs.nixlore.dev>
In-Reply-To: <560017@nixpkgs.nixlore.dev>
References: <560017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560017#issuecomment-5666377334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560017`
Commit: `6465859c7e07669118a384b072ddc2bc3a8b7e5e`

---
### `x86_64-linux`

  ❌ 9 packages failed to build:

- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-cli
- python313Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index
- python314Packages.llama-index-embeddings-openai-like
- paperless-ngx
- python314Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3

  ✅ 2 packages built:

- python313Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai

---

Error logs: `x86_64-linux`

python313Packages.llama-index-embeddings-openai-like
<pre>unpacking source archive /nix/store/2wy4zivvj2rlx3wns3cvkiziar0gm5rs-llama_index_embeddings_openai_like-0.4.0.tar.gz
source root is llama_index_embeddings_openai_like-0.4.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;llama_index_embeddings_openai_like-0.4.0/pyproject.toml&quot;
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
Successfully built llama_index_embeddings_openai_like-0.4.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_embeddings_openai_like-0.4.0-py3-none-any.whl
  - llama-index-embeddings-openai&lt;0.7,&gt;=0.6.0 not satisfied by version 0.7.0</pre>

python313Packages.llama-index-cli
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
  - llama-index-embeddings-openai&lt;0.7,&gt;=0.6.0 not satisfied by version 0.7.0</pre>

python314Packages.llama-index-readers-s3
<pre>unpacking source archive /nix/store/2kwxkmrvdqagv38rg7l3sg8nplw2p748-llama_index_readers_s3-0.7.0.tar.gz
source root is llama_index_readers_s3-0.7.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;llama_index_readers_s3-0.7.0/pyproject.toml&quot;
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
Successfully built llama_index_readers_s3-0.7.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_readers_s3-0.7.0-py3-none-any.whl
  - llama-index-embeddings-openai&lt;0.7,&gt;=0.6.0 not satisfied by version 0.7.0</pre>
