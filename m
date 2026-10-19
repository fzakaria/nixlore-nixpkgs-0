From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: 1.12.2 -> 1.13.0
Date: Mon, 19 Oct 2026 16:33:34 +0000
Message-ID: <575792.c6272106919@nixpkgs.nixlore.dev>
In-Reply-To: <575792@nixpkgs.nixlore.dev>
References: <575792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575792#issuecomment-6272106919
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575792 --checkout commit`
Commit: `b5ff7125151b53959c990395b4250a9b48b85f70`

---
### `aarch64-darwin`

  ❌ 7 packages failed to build:

- python313Packages.mmcv
- python313Packages.daft
- python313Packages.mmengine
- python314Packages.daft
- python314Packages.mmcv
- python314Packages.mmengine
- open-webui

  ✅ 60 packages built:

- langgraph-cli
- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.fish-audio-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.django-vcache
- python313Packages.mlflow
- python313Packages.mlflow-tracing
- python313Packages.mlflow-skinny
- python313Packages.nemo-relay
- python313Packages.ormsgpack
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.django-vcache
- python314Packages.fish-audio-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mlflow
- python314Packages.nemo-relay
- python314Packages.ormsgpack
- python314Packages.sagemaker-mlflow

---

open-webui
<pre>stripping (with command strip and flags -S) in /nix/store/72qp6f0x2zh9ngccc9m3vza3sk7p2liv-open-webui-0.12.3/lib /nix/store/72qp6f0x2zh9ngccc9m3vza3sk7p2liv-open-webui-0.12.3/bin
Rewriting #!/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/bin/python3.14 to #!/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8
wrapping `/nix/store/72qp6f0x2zh9ngccc9m3vza3sk7p2liv-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/gq42dyc3w2mgyyx5k2whg4bc9scbilmi-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/31s5k66q35jahgjgd86azshrw03h84xy-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/31s5k66q35jahgjgd86azshrw03h84xy-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/31s5k66q35jahgjgd86azshrw03h84xy-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/4pxf2s3bj73m9565cbxk26nhcfkrj6n3-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/4pxf2s3bj73m9565cbxk26nhcfkrj6n3-wrap-python-hook/nix-support/setup-hook
272 _callImplicitHook /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
289 _eval /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
228 runHook /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1674 fixupPhase /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1779 runPhase /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1834 genericBuild /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
