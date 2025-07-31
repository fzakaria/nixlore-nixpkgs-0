From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: 5.8.3 -> 5.9.2
Date: Thu, 31 Jul 2025 19:40:38 +0000
Message-ID: <429915.r3076687303@nixpkgs.nixlore.dev>
In-Reply-To: <429915@nixpkgs.nixlore.dev>
References: <429915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429915#pullrequestreview-3076687303
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ags_1` build error is related to this version update. I've sent the PR in https://github.com/NixOS/nixpkgs/pull/429933

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429915`
Commit: `ae3fb568bdbaee42b825f841960720eb4f35ae7d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ags_1

  :white_check_mark: 20 packages built:

- angular-language-server
- autobrr
- decibels
- element-desktop
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- ignition
- imgbrd-grabber
- kdePackages.karousel
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---

Error logs: `x86_64-linux`

ags_1
<pre>      |                                        ~~~~~~~~~~~~~~~~^~~~~~
../subprojects/gvc/gvc-mixer-stream.c:831:56: warning: unused parameter 'is_muted' [-Wunused-parameter]
  831 |                                        gboolean        is_muted)
      |                                        ~~~~~~~~~~~~~~~~^~~~~~~~
[16/22] Linking target subprojects/gvc/libgvc.so
[17/22] Generating subprojects/gutils/GUtils-1.0.gir with a custom command (wrapped by meson to set env)
[18/22] Generating subprojects/gvc/Gvc-1.0.gir with a custom command (wrapped by meson to set env)
[19/22] Generating subprojects/gutils/GUtils-1.0.typelib with a custom command
[20/22] Generating subprojects/gvc/Gvc-1.0.typelib with a custom command
[21/22] Generating src/typescript-compile with a custom command
FAILED: src/tsc-output
/nix/store/4y4nf45kb9hpc6qc5piwaja8mkfs12sq-typescript-5.9.2/bin/tsc --outDir /build/source/build/tsc-out
../src/service/greetd.ts(105,44): error TS2769: No overload matches this call.
  The last overload gave the following error.
    Argument of type 'ArrayBufferLike | number[]' is not assignable to parameter of type 'ArrayBuffer | ArrayLike<number>'.
      Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer | ArrayLike<number>'.
        Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer'.
          Types of property '[Symbol.toStringTag]' are incompatible.
            Type '"SharedArrayBuffer"' is not assignable to type '"ArrayBuffer"'.
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ags_1

  :white_check_mark: 20 packages built:

- angular-language-server
- autobrr
- decibels
- element-desktop
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- ignition
- imgbrd-grabber
- kdePackages.karousel
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---

Error logs: `aarch64-linux`

ags_1
<pre>      |                                        ~~~~~~~~~~~~~~~~^~~~~~
../subprojects/gvc/gvc-mixer-stream.c:831:56: warning: unused parameter 'is_muted' [-Wunused-parameter]
  831 |                                        gboolean        is_muted)
      |                                        ~~~~~~~~~~~~~~~~^~~~~~~~
[16/22] Linking target subprojects/gvc/libgvc.so
[17/22] Generating subprojects/gvc/Gvc-1.0.gir with a custom command (wrapped by meson to set env)
[18/22] Generating subprojects/gutils/GUtils-1.0.gir with a custom command (wrapped by meson to set env)
[19/22] Generating subprojects/gvc/Gvc-1.0.typelib with a custom command
[20/22] Generating subprojects/gutils/GUtils-1.0.typelib with a custom command
[21/22] Generating src/typescript-compile with a custom command
FAILED: src/tsc-output
/nix/store/ibny55v2vz74cpmaa9bvbz6w3iqaqdra-typescript-5.9.2/bin/tsc --outDir /build/source/build/tsc-out
../src/service/greetd.ts(105,44): error TS2769: No overload matches this call.
  The last overload gave the following error.
    Argument of type 'ArrayBufferLike | number[]' is not assignable to parameter of type 'ArrayBuffer | ArrayLike<number>'.
      Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer | ArrayLike<number>'.
        Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer'.
          Types of property '[Symbol.toStringTag]' are incompatible.
            Type '"SharedArrayBuffer"' is not assignable to type '"ArrayBuffer"'.
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- element-desktop

  :white_check_mark: 15 packages built:

- angular-language-server
- autobrr
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- imgbrd-grabber
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---

Error logs: `x86_64-darwin`

element-desktop
<pre>                    ^

Error: listen EPERM: operation not permitted /nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-4965-4230665008/tsx-351/26431.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1918:21)
    at listenInCluster (node:net:1997:12)
    at Server.listen (node:net:2119:5)
    at file:///nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-4965-4230665008/source/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-4965-4230665008/source/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-4965-4230665008/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-4965-4230665008/tsx-351/26431.pipe',
  port: -1
}

Node.js v22.17.0
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- element-desktop

  :white_check_mark: 15 packages built:

- angular-language-server
- autobrr
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- imgbrd-grabber
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---

Error logs: `aarch64-darwin`

element-desktop
<pre>                    ^

Error: listen EPERM: operation not permitted /nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-3340-743650452/tsx-351/8617.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1918:21)
    at listenInCluster (node:net:1997:12)
    at Server.listen (node:net:2119:5)
    at file:///nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-3340-743650452/source/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-3340-743650452/source/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-3340-743650452/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/var/nix/builds/nix-build-element-desktop-1.11.106.drv-3340-743650452/tsx-351/8617.pipe',
  port: -1
}

Node.js v22.17.0
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
