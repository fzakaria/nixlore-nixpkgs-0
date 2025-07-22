From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.105 -> 1.11.106
Date: Tue, 22 Jul 2025 05:08:01 +0000
Message-ID: <426596.c3101016611@nixpkgs.nixlore.dev>
In-Reply-To: <426596@nixpkgs.nixlore.dev>
References: <426596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426596#issuecomment-3101016611
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426596`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16435094493

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426596-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/99rah8fjpsd41gnn4ac2gi1j4xp3a86m-element-desktop-1.11.106 \
  /nix/store/267qdms17i2v6ixxsyi09m155ymmgrvk-element-web-1.11.106
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426596-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/mi2gk5956wglm2nf3m2mn471plr33g1l-element-desktop-1.11.106 \
  /nix/store/mbgivr7n1wyvfv2k6ynx8kw4wpiydpsc-element-web-1.11.106
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426596-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/7dl9v8zgprcs6xzdrsfyxi35zn20ak14-element-web-1.11.106
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426596-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/wwyrhwm9c58h8c60f0iparl0r31szivb-element-web-1.11.106
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- element-desktop
- element-web (element-web-unwrapped)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- element-desktop
- element-web (element-web-unwrapped)

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- element-desktop

  :white_check_mark: 1 package built:

- element-web (element-web-unwrapped)

---

Error logs: `x86_64-darwin`

element-desktop
<pre>                    ^

Error: listen EPERM: operation not permitted /nix/build/nix-build-element-desktop-1.11.106.drv-0/tsx-351/9716.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1918:21)
    at listenInCluster (node:net:1997:12)
    at Server.listen (node:net:2119:5)
    at file:///nix/build/nix-build-element-desktop-1.11.106.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/build/nix-build-element-desktop-1.11.106.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/build/nix-build-element-desktop-1.11.106.drv-0/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/build/nix-build-element-desktop-1.11.106.drv-0/tsx-351/9716.pipe',
  port: -1
}

Node.js v22.17.0
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- element-desktop

  :white_check_mark: 1 package built:

- element-web (element-web-unwrapped)

---

Error logs: `aarch64-darwin`

element-desktop
<pre>                    ^

Error: listen EPERM: operation not permitted /nix/build/nix-build-element-desktop-1.11.106.drv-0/tsx-351/8039.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1918:21)
    at listenInCluster (node:net:1997:12)
    at Server.listen (node:net:2119:5)
    at file:///nix/build/nix-build-element-desktop-1.11.106.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/build/nix-build-element-desktop-1.11.106.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/build/nix-build-element-desktop-1.11.106.drv-0/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/build/nix-build-element-desktop-1.11.106.drv-0/tsx-351/8039.pipe',
  port: -1
}

Node.js v22.17.0
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
