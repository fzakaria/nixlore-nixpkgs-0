From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.28.1 -> 0.33.0
Date: Mon, 08 Sep 2025 04:33:18 +0000
Message-ID: <441113.c3264562554@nixpkgs.nixlore.dev>
In-Reply-To: <441113@nixpkgs.nixlore.dev>
References: <441113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441113#issuecomment-3264562554
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441113`
Commit: `87bb34c281d33552231003181594a97df1d607b7`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pyrefly

---

Error logs: `aarch64-darwin`

pyrefly
<pre>client--->server {"method":"textDocument/didOpen","params":{"textDocument":{"languageId":"python","text":"# Copyright (c) Meta Platforms, Inc. and affiliates.\n#\n# This source code is licensed under the MIT license found in the\n# LICENSE file in the root directory of this source tree.\n\nfrom typing import List\n\nprint(List)\n","uri":"file:///private/tmp/nix-build-pyrefly-0.31.1.drv-0/.tmpCIWNvQ/imports_builtins.py","version":1}}}
client--->server {"id":2,"method":"textDocument/definition","params":{"position":{"character":7,"line":7},"textDocument":{"uri":"file:///private/tmp/nix-build-pyrefly-0.31.1.drv-0/.tmpCIWNvQ/imports_builtins.py"}}}
 WARN While finding Python interpreter.: Python environment (version, platform, or site-package-path) has value unset, but no Python interpreter could be found to query for values. Falling back to Pyrefly defaults for missing values.
DEBUG Running epoch 1 of run 0
DEBUG Committing transaction
Handling non-canceled request textDocument/definition (2)
client<---server {"method":"textDocument/publishDiagnostics","params":{"diagnostics":[],"uri":"file:///private/tmp/nix-build-pyrefly-0.31.1.drv-0/.tmpCIWNvQ/imports_builtins.py"}}
client<---server {"id":2,"result":{"range":{"end":{"character":4,"line":425},"start":{"character":0,"line":425}},"uri":"file:///private/tmp/nix-build-pyrefly-0.31.1.drv-0/pyrefly_bundled_typeshed/typing.pyi"}}

thread 'test::lsp::lsp_interaction::definition::definition_in_builtins' panicked at pyrefly/lib/test/lsp/lsp_interaction/object_model.rs:393:33:
Response validation failed: response must return the file `typing.py` from a site package. Response: Response { id: RequestId(I32(2)), result: Some(Object {"range": Object {"end": Object {"character": Number(4), "line": Number(425)}, "start": Object {"character": Number(0), "line": Number(425)}}, "uri": String("file:///private/tmp/nix-build-pyrefly-0.31.1.drv-0/pyrefly_bundled_typeshed/typing.pyi")}), error: None }
waiting for connection to close

failures:
    test::lsp::lsp_interaction::definition::definition_in_builtins

test result: FAILED(B. 2127 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 39.14s

error: test failed, to rerun pass `--lib`</pre>
