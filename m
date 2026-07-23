From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlinfo: unbreak darwin
Date: Thu, 23 Jul 2026 04:16:18 +0000
Message-ID: <544717.c5054270776@nixpkgs.nixlore.dev>
In-Reply-To: <544717@nixpkgs.nixlore.dev>
References: <544717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544717#issuecomment-5054270776
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544717`
Commit: `3f90fe00534cc8ab13ebc9953ad0f085d2ff5c88`

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- open-webui
- python313Packages.crawl4ai
- python313Packages.daft
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.sentence-transformers
- python314Packages.crawl4ai
- python314Packages.daft
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.manifest-ml
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 8 packages built:

- phonemizer
- python313Packages.dlinfo
- python313Packages.phonemizer
- python314Packages.dlinfo
- python314Packages.llm-sentence-transformers
- python314Packages.misaki
- python314Packages.phonemizer
- python314Packages.sentence-transformers

---

Error logs: `aarch64-darwin`

python313Packages.misaki
<pre>Successfully installed misaki-0.9.4-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-92384-1362828427/ in /nix/store/wry9803kwxl8xx701a5w6ixsxxvpjwv4-python3.13-misaki-0-unstable-2025-06-16...
patching script interpreter paths in /nix/store/wry9803kwxl8xx701a5w6ixsxxvpjwv4-python3.13-misaki-0-unstable-2025-06-16
stripping (with command strip and flags -S) in  /nix/store/wry9803kwxl8xx701a5w6ixsxxvpjwv4-python3.13-misaki-0-unstable-2025-06-16/lib
checking for references to /nix/var/nix/builds/nix-92384-1362828427/ in /nix/store/mqfvwga0pr7n7lnv4my36xh228rz6471-python3.13-misaki-0-unstable-2025-06-16-dist...
patching script interpreter paths in /nix/store/mqfvwga0pr7n7lnv4my36xh228rz6471-python3.13-misaki-0-unstable-2025-06-16-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: misaki misaki.espeak</pre>

python313Packages.sentence-transformers
<pre>        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating sentence_transformers.egg-info
writing sentence_transformers.egg-info/PKG-INFO
writing dependency_links to sentence_transformers.egg-info/dependency_links.txt
writing requirements to sentence_transformers.egg-info/requires.txt
writing top-level names to sentence_transformers.egg-info/top_level.txt
writing manifest file &#x27;sentence_transformers.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;sentence_transformers.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
adding license file &#x27;NOTICE.txt&#x27;
writing manifest file &#x27;sentence_transformers.egg-info/SOURCES.txt&#x27;
* Building wheel...</pre>

python314Packages.langchain-huggingface
<pre>copying path &#x27;/nix/store/yk9dhg02q4ddnrvh6nvhq4hj46s7p768-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/wnir8rlamz97s2yqysq23sik4kcxv32m-python3.14-hf-xet-1.5.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/1lbkpq8ihwx3jzwfs32di502nc69xvy5-python3.14-jsonpointer-3.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/qmbl5vmaxqcwzxyh72pxb9cpg8aiwm4v-python3.14-langchain-protocol-0.0.18&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jfki6jliy934y84ynylq5ikcldlzh1r1-python3.14-pytest-socket-0.8.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jxb98wkrq1m0kdvqxwdnsaa371vvnv3a-python3.14-requests-mock-1.12.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/1kgax70jfi1dydzgagjqcn92b6sbllxv-python3.14-requests-toolbelt-1.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/91gb01l86f43p47pcpm20g6r5m3mwcf6-python3.14-uuid-utils-0.17.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hcsr1rkp291vckj28pcvsilap9s6j5b6-python3.14-xxhash-3.8.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/k1is5jqy0w637scvn2ffk006zbpm40ik-python3.14-safetensors-0.8.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/kyqa4f46rwllk45ai4c2s4wp45dp6wyh-python3.14-lark-1.3.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/20a1jcv79y1p2j91dw3m8qi662bg3fqw-python3.14-jsonpatch-1.33&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/p8wxxvrvypqswx259g7zk8nfbns9wkcx-python3.14-langsmith-0.8.18&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/yqxm8laxxlzx3gyzm8n5rngmzr146ill-python3.14-huggingface-hub-1.16.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3xxrvm2nkd2s071ksmladq46yqg3kis1-python3.14-langchain-core-1.4.9&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8hfv8hzg8sl4237pvnvv4bjkp3i2san2-python3.14-tokenizers-0.22.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hcpcq2cbz33r9k4vl0wwzdh6xzl05pcb-python3.14-transformers-5.5.4&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>
