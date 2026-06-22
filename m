From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] pnpm: switch to nodejs-slim
Date: Mon, 22 Jun 2026 17:01:14 +0000
Message-ID: <530296.c4770823759@nixpkgs.nixlore.dev>
In-Reply-To: <530296@nixpkgs.nixlore.dev>
References: <530296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530296#issuecomment-4770823759
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530296 --package tsx --package shopify-cli --package seerr --package pnpm-fixup-state-db --package porn-vault --package sharkey --package taler-wallet-core --package podman-desktop --package zipline --package tests.pnpm --package python3Packages.gradio --package openclaw --package vtsls`
Commit: `762761c420a7094816089c796ea5425779ef182c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python3Packages.gradio

  :white_check_mark: 14 packages built:

- pnpm-fixup-state-db
- podman-desktop
- porn-vault
- seerr
- sharkey
- shopify-cli
- taler-wallet-core
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tsx
- vtsls
- zipline

---

python3Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 53 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

No new failures from the touched directly packages.
