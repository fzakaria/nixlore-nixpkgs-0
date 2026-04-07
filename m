From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: 0.0.42 -> 0.1.0
Date: Tue, 07 Apr 2026 09:24:16 +0000
Message-ID: <505399.c4197921094@nixpkgs.nixlore.dev>
In-Reply-To: <505399@nixpkgs.nixlore.dev>
References: <505399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505399#issuecomment-4197921094
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it with version 0.1.4 and get the following error:

`❯ result/bin/solidtime-desktop  --help
App threw an error during load
Error: /nix/store/lrg83wga4db73lzx64485flxynv3g5sd-solidtime-desktop-0.1.4/share/solidtime-desktop/node_modules/better-sqlite3/build/Release/better_sqlite3.node: undefined symbol: _ZN2v811HandleScopeC1EPNS_7IsolateE
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2617)
    at Module._extensions..node (node:internal/modules/cjs/loader:1980:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2617)
    at Module.load (node:internal/modules/cjs/loader:1540:32)
    at Module._load (node:internal/modules/cjs/loader:1342:12)
    at c._load (node:electron/js2c/node_init:2:17999)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1563:12)
    at require (node:internal/modules/helpers:152:16)
    at bindings (/nix/store/lrg83wga4db73lzx64485flxynv3g5sd-solidtime-desktop-0.1.4/share/solidtime-desktop/node_modules/bindings/bindings.js:112:48)
`

the error seems to be similar to the one in https://github.com/WiseLibs/better-sqlite3/issues/1295.

Edit: Same error with just released 0.1.5.
