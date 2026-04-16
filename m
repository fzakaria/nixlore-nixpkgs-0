From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.230
Date: Thu, 16 Apr 2026 21:30:58 +0000
Message-ID: <439818.c4263537972@nixpkgs.nixlore.dev>
In-Reply-To: <439818@nixpkgs.nixlore.dev>
References: <439818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439818#issuecomment-4263537972
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reduce the output size (~1GiB) by using `electron-builder`, but the app errored:

```
$ ./result/bin/tabby
[...]
Error: Cannot find module 'v8-compile-cache'
Require stack:
- /nix/store/inr8fqjzd5ddy8c41gaj9rb2kffjvf11-tabby-terminal-1.0.230/share/tabby/resources/app.asar/dist/main.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1463:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:140033)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1073:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1078:22)
    at Module._load (node:internal/modules/cjs/loader:1249:25)
    at c._load (node:electron/js2c/node_init:2:18047)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1563:12)
    at require (node:internal/modules/helpers:152:16)
    at 4997 (/nix/store/inr8fqjzd5ddy8c41gaj9rb2kffjvf11-tabby-terminal-1.0.230/share/tabby/resources/app.asar/dist/main.js:2:490756)
```
