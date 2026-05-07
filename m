From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-genai: 1.67.0 -> 1.68.0
Date: Thu, 07 May 2026 16:18:17 +0000
Message-ID: <503957.c4398915931@nixpkgs.nixlore.dev>
In-Reply-To: <503957@nixpkgs.nixlore.dev>
References: <503957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503957#issuecomment-4398915931
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503957`
Commit: [`b4f51ef15901cf384b82b9784544dec08d915522`](https://github.com/NixOS/nixpkgs/commit/b4f51ef15901cf384b82b9784544dec08d915522) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4f51ef15901cf384b82b9784544dec08d915522..pull/503957/head))
Merge: [`8aa9e43089d4e711dc0ae10a441542b62d77c73a`](https://github.com/NixOS/nixpkgs/commit/8aa9e43089d4e711dc0ae10a441542b62d77c73a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25507444904

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.home-assistant-component-tests.google_generative_ai_conversation

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 30 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- frigate
- gpt-cli
- gpt-cli.dist
- newelle
- open-webui
- open-webui.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python314Packages.chatlas
- python314Packages.chatlas.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.google-genai
- python314Packages.google-genai.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- shell-gpt
- shell-gpt.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=4&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.home-assistant-component-tests.google_generative_ai_conversation

  :white_check_mark: 30 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- frigate
- gpt-cli
- gpt-cli.dist
- newelle
- open-webui
- open-webui.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python314Packages.chatlas
- python314Packages.chatlas.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.google-genai
- python314Packages.google-genai.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- shell-gpt
- shell-gpt.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- gpt-cli
- gpt-cli.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python314Packages.chatlas
- python314Packages.chatlas.dist
- python314Packages.google-genai
- python314Packages.google-genai.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- shell-gpt
- shell-gpt.dist
