From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Mon, 08 Jun 2026 13:57:29 +0000
Message-ID: <506686.c4649718694@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#issuecomment-4649718694
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506686`
Commit: `f69a33e7c0037c2ef1caf59dbf7afb75ed4a9103`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- actual-client

  :white_check_mark: 1 package built:

- actual-server

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- actual-client

  :white_check_mark: 1 package built:

- actual-server

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- actual-server

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- actual-server

---

actual-server
<pre>    at onwarn (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/@vitejs/plugin-react/dist/index.js:40:7)
    at file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33083:28
    at onRollupLog (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33078:63)
    at onLog (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:32847:4)
    at file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/rolldown/dist/shared/rolldown-build-DtGk-m96.mjs:50:26
    at logger (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/rolldown/dist/shared/rolldown-build-DtGk-m96.mjs:41:3)
    at onLog (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/rolldown/dist/shared/bindingify-input-options-DYpBf1OG.mjs:2015:32)
    at aggregateBindingErrorsIntoJsError (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/rolldown/dist/shared/error-w0u7biK-.mjs:48:18)
    at unwrapBindingResult (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/rolldown/dist/shared/error-w0u7biK-.mjs:18:128)
    at #build (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/rolldown/dist/shared/rolldown-build-DtGk-m96.mjs:3313:34)
    at async buildEnvironment (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:32954:64)
    at async Object.build (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33376:19)
    at async Object.buildApp (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33373:153)
    at async CAC.&lt;anonymous&gt; (file:///nix/var/nix/builds/nix-30951-1367070491/actualbudget-actual-source/node_modules/vite/dist/node/cli.js:778:3) {
  errors: [Getter/Setter]
}

┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈
Took a total of 27.22s to complete.
</pre>

---

actual-server
<pre>    at onwarn (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/@vitejs/plugin-react/dist/index.js:40:7)
    at file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33083:28
    at onRollupLog (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33078:63)
    at onLog (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:32847:4)
    at file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/rolldown/dist/shared/rolldown-build-DtGk-m96.mjs:50:26
    at logger (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/rolldown/dist/shared/rolldown-build-DtGk-m96.mjs:41:3)
    at onLog (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/rolldown/dist/shared/bindingify-input-options-DYpBf1OG.mjs:2015:32)
    at aggregateBindingErrorsIntoJsError (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/rolldown/dist/shared/error-w0u7biK-.mjs:48:18)
    at unwrapBindingResult (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/rolldown/dist/shared/error-w0u7biK-.mjs:18:128)
    at #build (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/rolldown/dist/shared/rolldown-build-DtGk-m96.mjs:3313:34)
    at async buildEnvironment (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:32954:64)
    at async Object.build (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33376:19)
    at async Object.buildApp (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33373:153)
    at async CAC.&lt;anonymous&gt; (file:///nix/var/nix/builds/nix-30561-338602927/actualbudget-actual-source/node_modules/vite/dist/node/cli.js:778:3) {
  errors: [Getter/Setter]
}

┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈
Took a total of 16.81s to complete.
</pre>
