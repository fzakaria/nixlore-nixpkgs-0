From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdxgen: remove unnecessasry xcbuild
Date: Sun, 29 Mar 2026 23:21:26 +0000
Message-ID: <502986.c4151297831@nixpkgs.nixlore.dev>
In-Reply-To: <502986@nixpkgs.nixlore.dev>
References: <502986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502986#issuecomment-4151297831
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502986`
Commit: [`12a6b362611290f616bd4f0a94456d343f984ab0`](https://github.com/NixOS/nixpkgs/commit/12a6b362611290f616bd4f0a94456d343f984ab0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12a6b362611290f616bd4f0a94456d343f984ab0..pull/502986/head))
Merge: [`05217a80b738303441b65107147a5b859edb5497`](https://github.com/NixOS/nixpkgs/commit/05217a80b738303441b65107147a5b859edb5497)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23721049313

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502986-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6iglzq869spkl7726j8c7gxhkd7laxfy-cdxgen-11.10.0 \
  /nix/store/079s5crm78905a0g4b5bmhabhrv7h4ds-dep-scan-6.1.0 \
  /nix/store/7gy31p2fs1d6cc58i97f5ml7rrdwigrr-dep-scan-6.1.0-dist
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- cdxgen
- dep-scan
- dep-scan.dist

---

Error logs: `x86_64-darwin`

cdxgen
<pre>gyp info spawn args &#x27;-Dmodule_root_dir=/nix/build/nix-22035-1145443941/source/node_modules/.pnpm/@appthreat+sqlite3@6.0.9/node_modules/@appthreat/sqlite3&#x27;,
gyp info spawn args &#x27;-Dnode_engine=v8&#x27;,
gyp info spawn args &#x27;--depth=.&#x27;,
gyp info spawn args &#x27;--no-parallel&#x27;,
gyp info spawn args &#x27;--generator-output&#x27;,
gyp info spawn args &#x27;build&#x27;,
gyp info spawn args &#x27;-Goutput_dir=.&#x27;
gyp info spawn args ]
gyp: No Xcode or CLT version detected!
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/zlz3dzmwwl01vabshizq9v5z02mqjqsg-node-gyp-12.2.0/lib/node_modules/node-gyp/lib/configure.js:317:18)
gyp ERR! stack at ChildProcess.emit (node:events:508:28)
gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:294:12)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node&quot; &quot;/nix/store/zlz3dzmwwl01vabshizq9v5z02mqjqsg-node-gyp-12.2.0/lib/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
gyp ERR! cwd /nix/build/nix-22035-1145443941/source/node_modules/.pnpm/@appthreat+sqlite3@6.0.9/node_modules/@appthreat/sqlite3
gyp ERR! node -v v24.14.0
gyp ERR! node-gyp -v v12.2.0
gyp ERR! not ok </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- cdxgen
- dep-scan
- dep-scan.dist
