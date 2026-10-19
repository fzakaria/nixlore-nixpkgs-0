From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: 1.12.2 -> 1.13.0
Date: Mon, 19 Oct 2026 16:49:31 +0000
Message-ID: <575792.c6272421473@nixpkgs.nixlore.dev>
In-Reply-To: <575792@nixpkgs.nixlore.dev>
References: <575792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575792#issuecomment-6272421473
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575792`
Commit: `b5ff7125151b53959c990395b4250a9b48b85f70`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.mmcv
- python314Packages.mmengine
- open-webui

  ✅ 64 packages built:

- python313Packages.fish-audio-sdk
- python313Packages.django-vcache
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-openai
- python313Packages.databricks-sdk
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langchain-deepseek
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langgraph-prebuilt
- python313Packages.langchain-aws
- glitchtip
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.mlflow-skinny
- python313Packages.langchain-sail
- python313Packages.langchain-mongodb
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.ormsgpack
- python313Packages.nemo-relay
- python313Packages.sagemaker-mlflow
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-cli
- python313Packages.daft
- python314Packages.fish-audio-sdk
- python313Packages.mlflow-tracing
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python313Packages.langgraph-store-mongodb
- langgraph-cli
- python313Packages.mlflow
- python314Packages.databricks-sdk
- python314Packages.django-vcache
- python314Packages.langchain-deepseek
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langchain-openai
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-sail
- python314Packages.langchain-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.nemo-relay
- python314Packages.ormsgpack
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langchain-xai
- python314Packages.mlflow
- python314Packages.sagemaker-mlflow
- mlflow-server
- python314Packages.daft
- tests.home-assistant-components.fish_audio

---

open-webui
<pre>stripping (with command strip and flags -S -p) in /nix/store/jnw7chk3xw82sild9z9if60fcsgfwz2g-open-webui-0.12.3/lib /nix/store/jnw7chk3xw82sild9z9if60fcsgfwz2g-open-webui-0.12.3/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/jnw7chk3xw82sild9z9if60fcsgfwz2g-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/88raxqhjdyfh85kdkl4970mgaggs7scq-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
