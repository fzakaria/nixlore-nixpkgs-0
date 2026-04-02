From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Thu, 02 Apr 2026 21:31:36 +0000
Message-ID: <497465.c4180596255@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4180596255
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497465`
Commit: [`6ade1532c57ec97725a6ffa8faff0d232207f051`](https://github.com/NixOS/nixpkgs/commit/6ade1532c57ec97725a6ffa8faff0d232207f051) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ade1532c57ec97725a6ffa8faff0d232207f051..pull/497465/head))
Merge: [`603395f557c0cc81322a5e4378c284e223a6d141`](https://github.com/NixOS/nixpkgs/commit/603395f557c0cc81322a5e4378c284e223a6d141)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23922651395

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0l049j15izsb9f143vblyvd7dyc3fpjl-t3code-0.0.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/faj2babxbqy8c9rrrm596jjr9flim9n7-t3code-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- t3code

---

Error logs: `x86_64-darwin`

t3code
<pre>  File &quot;/nix/store/zlz3dzmwwl01vabshizq9v5z02mqjqsg-node-gyp-12.2.0/lib/node_modules/node-gyp/gyp/pylib/gyp/generator/xcode.py&quot;, line 17, in &lt;module&gt;
    import gyp.xcode_ninja
  File &quot;/nix/store/zlz3dzmwwl01vabshizq9v5z02mqjqsg-node-gyp-12.2.0/lib/node_modules/node-gyp/gyp/pylib/gyp/xcode_ninja.py&quot;, line 20, in &lt;module&gt;
    import gyp.generator.ninja
  File &quot;/nix/store/zlz3dzmwwl01vabshizq9v5z02mqjqsg-node-gyp-12.2.0/lib/node_modules/node-gyp/gyp/pylib/gyp/generator/ninja.py&quot;, line 8, in &lt;module&gt;
    import ctypes
  File &quot;/nix/store/p32crzdzwmjvwqizjrmj4lm7a1igx6sf-python3-minimal-3.13.12/lib/python3.13/ctypes/__init__.py&quot;, line 10, in &lt;module&gt;
    from _ctypes import Union, Structure, Array
ModuleNotFoundError: No module named &#x27;_ctypes&#x27;
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/zlz3dzmwwl01vabshizq9v5z02mqjqsg-node-gyp-12.2.0/lib/node_modules/node-gyp/lib/configure.js:317:18)
gyp ERR! stack at ChildProcess.emit (node:events:508:28)
gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:294:12)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node&quot; &quot;/nix/store/zlz3dzmwwl01vabshizq9v5z02mqjqsg-node-gyp-12.2.0/lib/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
gyp ERR! cwd /nix/build/nix-8894-1079334171/source/node_modules/.bun/node-pty@1.1.0/node_modules/node-pty
gyp ERR! node -v v24.14.0
gyp ERR! node-gyp -v v12.2.0
gyp ERR! not ok </pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- t3code

---

Error logs: `aarch64-darwin`

t3code
<pre>  File &quot;/nix/store/zmp02w3g3zx0rcni0vincs9vxr2db2x8-node-gyp-12.2.0/lib/node_modules/node-gyp/gyp/pylib/gyp/generator/xcode.py&quot;, line 17, in &lt;module&gt;
    import gyp.xcode_ninja
  File &quot;/nix/store/zmp02w3g3zx0rcni0vincs9vxr2db2x8-node-gyp-12.2.0/lib/node_modules/node-gyp/gyp/pylib/gyp/xcode_ninja.py&quot;, line 20, in &lt;module&gt;
    import gyp.generator.ninja
  File &quot;/nix/store/zmp02w3g3zx0rcni0vincs9vxr2db2x8-node-gyp-12.2.0/lib/node_modules/node-gyp/gyp/pylib/gyp/generator/ninja.py&quot;, line 8, in &lt;module&gt;
    import ctypes
  File &quot;/nix/store/9f44qqdb2vjk7y0vp7hni2ys6mwldcl5-python3-minimal-3.13.12/lib/python3.13/ctypes/__init__.py&quot;, line 10, in &lt;module&gt;
    from _ctypes import Union, Structure, Array
ModuleNotFoundError: No module named &#x27;_ctypes&#x27;
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/zmp02w3g3zx0rcni0vincs9vxr2db2x8-node-gyp-12.2.0/lib/node_modules/node-gyp/lib/configure.js:317:18)
gyp ERR! stack at ChildProcess.emit (node:events:508:28)
gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:294:12)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/z05gk72w5i2d4as6kdx338q4c1jy5y1f-nodejs-slim-24.14.0/bin/node&quot; &quot;/nix/store/zmp02w3g3zx0rcni0vincs9vxr2db2x8-node-gyp-12.2.0/lib/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
gyp ERR! cwd /nix/build/nix-3023-1760694469/source/node_modules/.bun/node-pty@1.1.0/node_modules/node-pty
gyp ERR! node -v v24.14.0
gyp ERR! node-gyp -v v12.2.0
gyp ERR! not ok </pre>
