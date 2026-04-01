From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: 0.0.42 -> 0.1.0
Date: Wed, 01 Apr 2026 00:19:44 +0000
Message-ID: <505399.r4040981525@nixpkgs.nixlore.dev>
In-Reply-To: <505399@nixpkgs.nixlore.dev>
References: <505399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505399#pullrequestreview-4040981525
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

does not work on wayland:
❯ solidtime-desktop --help
App threw an error during load
Error: /nix/store/h9l78k22yjx7s6acvwn1bcpqfivfg5bq-solidtime-desktop-0.1.0/share/solidtime-desktop/node_modules/better-sqlite3/build/Release/better_sqlite3.node: undefined symbol: _ZN2v811HandleScopeC1EPNS_7IsolateE
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2617)
    at Module._extensions..node (node:internal/modules/cjs/loader:1980:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2617)
    at Module.load (node:internal/modules/cjs/loader:1540:32)
    at Module._load (node:internal/modules/cjs/loader:1342:12)
    at c._load (node:electron/js2c/node_init:2:17999)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1563:12)
    at require (node:internal/modules/helpers:152:16)
    at bindings (/nix/store/h9l78k22yjx7s6acvwn1bcpqfivfg5bq-solidtime-desktop-0.1.0/share/solidtime-desktop/node_modules/bindings/bindings.js:112:48)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: /nix/store/h9l78k22yjx7s6acvwn1bcpqfivfg5bq-solidtime-desktop-0.1.0/share/solidtime-desktop/node_modules/better-sqlite3/build/Release/better_sqlite3.node: undefined symbol: _ZN2v811HandleScopeC1EPNS_7IsolateE
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2617)
    at Module._extensions..node (node:internal/modules/cjs/loader:1980:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2617)
    at Module.load (node:internal/modules/cjs/loader:1540:32)
    at Module._load (node:internal/modules/cjs/loader:1342:12)
    at c._load (node:electron/js2c/node_init:2:17999)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1563:12)
    at require (node:internal/modules/helpers:152:16)
    at bindings (/nix/store/h9l78k22yjx7s6acvwn1bcpqfivfg5bq-solidtime-desktop-0.1.0/share/solidtime-desktop/node_modules/bindings/bindings.js:112:48)
[34748:0401/021853.320889:ERROR:ui/ozone/platform/wayland/gpu/wayland_surface_factory.cc:251] '--ozone-platform=wayland' is not compatible with Vulkan. Consider switching to '--ozone-platform=x11' or disabling Vulkan
