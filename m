From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 05 Aug 2026 16:39:55 +0000
Message-ID: <506686.c5194588255@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#issuecomment-5194588255
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506686`
Commit: `5ef3f33e6136f909118c3fd54d04a641e4552fb3`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- actual-client
- actual-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- actual-client
- actual-server

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- actual-server

---

actual-server
<pre>    at file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33190:71
    at onwarn (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/@vitejs/plugin-react/dist/index.js:40:7)
    at file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33190:28
    at onRollupLog (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33185:63)
    at onLog (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:32953:4)
    at file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/rolldown-build-CtPvmZgJ.mjs:50:26
    at logger (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/rolldown-build-CtPvmZgJ.mjs:41:3)
    at aggregateBindingErrorsIntoJsError (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/error-BHRSI0R7.mjs:48:18)
    at unwrapBindingResult (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/error-BHRSI0R7.mjs:18:128)
    at #build (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/rolldown-build-CtPvmZgJ.mjs:3276:34)
    at async buildEnvironment (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33061:66)
    at async Object.build (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33483:19)
    at async Object.buildApp (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33480:153)
    at async CAC.&lt;anonymous&gt; (file:///nix/var/nix/builds/nix-50443-2322861769/actualbudget-actual-source/node_modules/vite/dist/node/cli.js:776:3) {
  errors: [Getter/Setter]
}

┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈
Took a total of 31.86s to complete.
</pre>
