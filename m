From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Sun, 05 Jul 2026 21:49:13 +0000
Message-ID: <506686.c4887705374@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#issuecomment-4887705374
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actual-server on darwin is broken on master

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506686`
Commit: `95cde4b0f9996b0a716e38ba42fc1e72017a9417`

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
<pre>    at file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33382:71
    at onwarn (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/@vitejs/plugin-react/dist/index.js:40:7)
    at file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33382:28
    at onRollupLog (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33377:63)
    at onLog (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33146:4)
    at file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/rolldown-build-CrPk_lZe.mjs:50:26
    at logger (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/rolldown-build-CrPk_lZe.mjs:41:3)
    at aggregateBindingErrorsIntoJsError (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/error-BuvQYXuZ.mjs:48:18)
    at unwrapBindingResult (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/error-BuvQYXuZ.mjs:18:128)
    at #build (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/node_modules/rolldown/dist/shared/rolldown-build-CrPk_lZe.mjs:3246:34)
    at async buildEnvironment (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33253:64)
    at async Object.build (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33675:19)
    at async Object.buildApp (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/chunks/node.js:33672:153)
    at async CAC.&lt;anonymous&gt; (file:///nix/var/nix/builds/nix-25024-4168713723/actualbudget-actual-source/node_modules/vite/dist/node/cli.js:777:3) {
  errors: [Getter/Setter]
}

┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈
Took a total of 18.84s to complete.
</pre>
