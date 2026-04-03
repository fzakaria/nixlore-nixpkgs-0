From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 03:55:29 +0000
Message-ID: <497465.c4181680347@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4181680347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497465`
Commit: [`de72e4171db21f8c7bfa2e67a21d79486c3f74e8`](https://github.com/NixOS/nixpkgs/commit/de72e4171db21f8c7bfa2e67a21d79486c3f74e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de72e4171db21f8c7bfa2e67a21d79486c3f74e8..pull/497465/head))
Merge: [`9574185f6abd02aa3d6e686bd8e86aa1f314ddfb`](https://github.com/NixOS/nixpkgs/commit/9574185f6abd02aa3d6e686bd8e86aa1f314ddfb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23932839011

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gk3sg8v8rs4gzy2zi6d6axbd85g8qqqh-t3code-0.0.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qa7z54kb6s6ndkvgqzcgrs3cy5pb1rbl-t3code-0.0.15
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
<pre>gyp info spawn args &#x27;-Dmodule_root_dir=/nix/build/nix-14646-1033281645/source/node_modules/.bun/node-pty@1.1.0/node_modules/node-pty&#x27;,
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
gyp ERR! cwd /nix/build/nix-14646-1033281645/source/node_modules/.bun/node-pty@1.1.0/node_modules/node-pty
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
<pre>  CXX(target) Release/obj.target/spawn-helper/src/unix/spawn-helper.o
  LINK(target) Release/spawn-helper
make: Leaving directory &#x27;/nix/build/nix-19039-3985688546/source/node_modules/.bun/node-pty@1.1.0/node_modules/node-pty/build&#x27;
gyp info ok
&gt; Cleaning release folder...
&gt; Moving conpty.dll...
  SKIPPED (not Windows)
/nix/build/nix-19039-3985688546/source
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
$ vite build
error during build:
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}
error: script &quot;build&quot; exited with code 1</pre>
