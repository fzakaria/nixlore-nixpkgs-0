From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 6.2.2 -> 6.3.0
Date: Mon, 17 Aug 2026 07:29:12 +0000
Message-ID: <552245.c5313115848@nixpkgs.nixlore.dev>
In-Reply-To: <552245@nixpkgs.nixlore.dev>
References: <552245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552245#issuecomment-5313115848
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update, starting `mattermost-desktop` leads to
```
09:27:25.258 › Logger Log level set to: { level: 'info' }
App threw an error during load
Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2625)
    at Object.<anonymous> (node:internal/modules/cjs/loader:2039:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2852)
    at Module.load (node:internal/modules/cjs/loader:1601:32)
    at node:internal/modules/cjs/loader:1403:12
    at Module._load (node:electron/js2c/node_init:2:18095)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1624:12)
    at require (node:internal/modules/helpers:153:16)
    at Object.<anonymous> (/nix/store/4qrfnbxd3mf77cd25l0q2s76xxxz12lb-mattermost-desktop-6.3.0/share/mattermost-desktop/app.asar/node_modules/@koromix/koffi-linux-x64/index.js:12:14)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2625)
    at Object.<anonymous> (node:internal/modules/cjs/loader:2039:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2852)
    at Module.load (node:internal/modules/cjs/loader:1601:32)
    at node:internal/modules/cjs/loader:1403:12
    at Module._load (node:electron/js2c/node_init:2:18095)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1624:12)
    at require (node:internal/modules/helpers:153:16)
    at Object.<anonymous> (/nix/store/4qrfnbxd3mf77cd25l0q2s76xxxz12lb-mattermost-desktop-6.3.0/share/mattermost-desktop/app.asar/node_modules/@koromix/koffi-linux-x64/index.js:12:14)
```
Is this something I have to fix here, or in Nixpkgs?
