From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmh3: 5.2.1 -> 5.3.1
Date: Mon, 19 Oct 2026 16:59:18 +0000
Message-ID: <575790.c6272611411@nixpkgs.nixlore.dev>
In-Reply-To: <575790@nixpkgs.nixlore.dev>
References: <575790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575790#issuecomment-6272611411
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575790 --checkout commit`
Commit: `5d554f9cb35774fa24c21ee66c6c8f7a10a8a7ac`

---
### `aarch64-darwin`

  ❌ 9 packages failed to build:

- bbot
- python313Packages.google-cloud-spanner
- open-webui
- python313Packages.docling-jobkit
- python313Packages.daft
- python314Packages.daft
- python314Packages.google-cloud-spanner
- python314Packages.docling-jobkit
- tocpdf

  ✅ 51 packages built:

- aclpubcheck
- exegol
- pandera
- markitdown
- markitdown-mcp
- python313Packages.chromadb
- python313Packages.fastembed
- python313Packages.ipfshttpclient
- python313Packages.langchain-chroma
- python313Packages.layoutparser
- python313Packages.mmh3
- python313Packages.multiaddr
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.py-cid
- python313Packages.py-multihash
- python313Packages.pyiceberg
- python313Packages.pytest-cid
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.unstructured-inference
- python314Packages.chromadb
- python313Packages.mlcroissant
- python314Packages.fastembed
- python314Packages.ipfshttpclient
- python314Packages.layoutparser
- python314Packages.langchain-chroma
- python314Packages.markitdown
- python314Packages.mmh3
- python314Packages.mlcroissant
- python314Packages.pandantic
- python314Packages.multiaddr
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pandera
- python314Packages.py-multihash
- python314Packages.pyiceberg
- python314Packages.pytest-cid
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.py-cid
- seagoat
- python314Packages.unstructured-inference
- python314Packages.llama-index-vector-stores-chroma
- python313Packages.markitdown
- vectorcode
- vimPlugins.vectorcode-nvim
- unstructured-api

---

open-webui
<pre>stripping (with command strip and flags -S) in /nix/store/a4wayvyfjfywal2sf99ap2djkkk8mfwc-open-webui-0.12.3/lib /nix/store/a4wayvyfjfywal2sf99ap2djkkk8mfwc-open-webui-0.12.3/bin
Rewriting #!/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/bin/python3.14 to #!/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8
wrapping `/nix/store/a4wayvyfjfywal2sf99ap2djkkk8mfwc-open-webui-0.12.3/bin/open-webui&#x27;...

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
