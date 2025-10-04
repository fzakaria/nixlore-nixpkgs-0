From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupytext: 1.17.2 -> 1.17.3
Date: Sat, 04 Oct 2025 17:22:25 +0000
Message-ID: <448379.c3368428171@nixpkgs.nixlore.dev>
In-Reply-To: <448379@nixpkgs.nixlore.dev>
References: <448379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448379#issuecomment-3368428171
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448379`
Commit: [`67238c9c8c4595f6e35d58eed0cd6c94cb02f54a`](https://github.com/NixOS/nixpkgs/commit/67238c9c8c4595f6e35d58eed0cd6c94cb02f54a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67238c9c8c4595f6e35d58eed0cd6c94cb02f54a..pull/448379/head))
Merge: [`8f44d18b078162f690957635c00edabbf093b869`](https://github.com/NixOS/nixpkgs/commit/8f44d18b078162f690957635c00edabbf093b869)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18245446658

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- nbqa
- nbqa.dist
- python312Packages.euporie
- python312Packages.euporie.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist

---

Error logs: `x86_64-linux`

python312Packages.jupytext
<pre>Executing yarnBerryConfigHook
Validating consistency between /build/source/jupyterlab/yarn.lock and /nix/store/n4hs59pck9ipbnrw77zwxq2m9kpfxj6b-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: ┌ Resolution step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com
    at ClientRequest.&lt;anonymous&gt; (/nix/store/kx8h30kqgnh3dp9z6np6mnz65633pbcr-yarn-berry-offline-3.8.7/bin/yarn:195:14340)
    at Object.onceWrapper (node:events:634:26)
    at ClientRequest.emit (node:events:531:35)
    at o.emit (/nix/store/kx8h30kqgnh3dp9z6np6mnz65633pbcr-yarn-berry-offline-3.8.7/bin/yarn:190:90286)
    at emitErrorEvent (node:_http_client:105:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:519:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
➤ YN0000: └ Completed in 7s 433ms
➤ YN0000: Failed with errors in 7s 438ms</pre>

python313Packages.jupytext
<pre>Executing yarnBerryConfigHook
Validating consistency between /build/source/jupyterlab/yarn.lock and /nix/store/n4hs59pck9ipbnrw77zwxq2m9kpfxj6b-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: ┌ Resolution step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com
    at ClientRequest.&lt;anonymous&gt; (/nix/store/kx8h30kqgnh3dp9z6np6mnz65633pbcr-yarn-berry-offline-3.8.7/bin/yarn:195:14340)
    at Object.onceWrapper (node:events:634:26)
    at ClientRequest.emit (node:events:531:35)
    at o.emit (/nix/store/kx8h30kqgnh3dp9z6np6mnz65633pbcr-yarn-berry-offline-3.8.7/bin/yarn:190:90286)
    at emitErrorEvent (node:_http_client:105:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:519:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
➤ YN0000: └ Completed in 7s 321ms
➤ YN0000: Failed with errors in 7s 325ms</pre>

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- nbqa
- nbqa.dist
- python312Packages.euporie
- python312Packages.euporie.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist

---

Error logs: `aarch64-linux`

python312Packages.jupytext
<pre>Executing yarnBerryConfigHook
Validating consistency between /build/source/jupyterlab/yarn.lock and /nix/store/n4hs59pck9ipbnrw77zwxq2m9kpfxj6b-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: ┌ Resolution step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com
    at ClientRequest.&lt;anonymous&gt; (/nix/store/4yjfxgaj7y2f6mfjx0la3568wzsa5zyw-yarn-berry-offline-3.8.7/bin/yarn:195:14340)
    at Object.onceWrapper (node:events:634:26)
    at ClientRequest.emit (node:events:531:35)
    at o.emit (/nix/store/4yjfxgaj7y2f6mfjx0la3568wzsa5zyw-yarn-berry-offline-3.8.7/bin/yarn:190:90286)
    at emitErrorEvent (node:_http_client:105:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:519:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
➤ YN0000: └ Completed in 7s 284ms
➤ YN0000: Failed with errors in 7s 288ms</pre>

python313Packages.jupytext
<pre>Executing yarnBerryConfigHook
Validating consistency between /build/source/jupyterlab/yarn.lock and /nix/store/n4hs59pck9ipbnrw77zwxq2m9kpfxj6b-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: ┌ Resolution step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com
    at ClientRequest.&lt;anonymous&gt; (/nix/store/4yjfxgaj7y2f6mfjx0la3568wzsa5zyw-yarn-berry-offline-3.8.7/bin/yarn:195:14340)
    at Object.onceWrapper (node:events:634:26)
    at ClientRequest.emit (node:events:531:35)
    at o.emit (/nix/store/4yjfxgaj7y2f6mfjx0la3568wzsa5zyw-yarn-berry-offline-3.8.7/bin/yarn:190:90286)
    at emitErrorEvent (node:_http_client:105:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:519:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
➤ YN0000: └ Completed in 7s 286ms
➤ YN0000: Failed with errors in 7s 291ms</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 18 packages failed to build:

- nbqa
- nbqa.dist
- python312Packages.euporie
- python312Packages.euporie.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 18 packages failed to build:

- nbqa
- nbqa.dist
- python312Packages.euporie
- python312Packages.euporie.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
