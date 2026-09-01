From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.10.0 -> 0.11.0
Date: Tue, 01 Sep 2026 06:18:31 +0000
Message-ID: <558539.c5489756767@nixpkgs.nixlore.dev>
In-Reply-To: <558539@nixpkgs.nixlore.dev>
References: <558539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558539#issuecomment-5489756767
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558539`
Commit: `8b5249c22d17f40d5a80afed0c09faafbd25707b`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- cyberstrike
- duplicati
- kilo

  :white_check_mark: 37 packages built:

- alt-tab-macos
- amp-cli
- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- codegraph
- context-mode
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- gowebly
- handy
- hunk
- iloader
- itsycal
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- mystmd
- opencode
- opencode-desktop
- powertop-macos
- rcodesign
- stats
- swagger-typescript-api
- uutils-coreutils
- uutils-coreutils-noprefix
- vimPlugins.kulala-nvim
- wezterm

---

Error logs: `aarch64-darwin`

cyberstrike
<pre>    &quot;rekram1-node&quot;,
    &quot;thdxr&quot;,
    &quot;kommander&quot;,
    &quot;jayair&quot;,
    &quot;fwang&quot;,
    &quot;adamdotdevin&quot;,
    &quot;iamdavidhill&quot;,
    &quot;cyberstrike-agent[bot]&quot;,
    &quot;R44VC0RP&quot;
  ]
}
Generated models-snapshot.ts
Loaded 22 migrations
building cyberstrike-darwin-arm64
11227 | var module = await import(`@opentui/core-${process.platform}-${process.arch}/index.ts`);
                                  ^
error: Could not resolve: &quot;@opentui/core-darwin-arm64/index.ts&quot;. Maybe you need to &quot;bun install&quot;?
    at /nix/var/nix/builds/nix-55214-1095375192/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.3.13 (macOS arm64)</pre>

duplicati
<pre>copying path &#x27;/nix/store/jir3y7jg0nvnp64gb4chfl3h12qbqzg7-perl5.42.3-SUPER-1.20190531&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/16msbaz8k82g5j2s4sg6wqp5b3n3fsxs-runtime.osx-arm64.Microsoft.DotNet.ILCompiler-10.0.11&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/7bzzky2r6py2xkw40adjy7xd5j1g32s2-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-10.0.11&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/f4ss1jyk1hansfk6qp3889bb9mpp42yg-sigtool-0.1.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/l1if64a7lzm9sllrvgvws9k29l24g7wd-perl5.42.3-Test-MockModule-0.177.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bpxgwfya7zq099pjivhmx70xiwlms5xp-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vwnr8nr0332c0c8k659v64hj33kgsmm6-sqlite-net-pcl-1.7.335&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gh2ypmxwmv348baygijfcdb11s21yb13-perl5.42.3-Archive-Zip-1.68&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3qrxgxn77p9dg4dp98rxhzjzypyga73b-dotnet-sdk-10.0.400&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/snfmpzfb2vz2hgxz4xl722pbv130hdb9-sqlite-net-pcl-1.9.172&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/yzv691cg31ly8ca48xcgyqax10i6d90f-uplink.NET-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/m6jg064c0s8sc5g2fqz1wqg6xk1pjjn1-uplink.NET.Linux-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9mm5ny17r34f5hy4rm3f4va5kqdbgx8q-perl5.42.3-strip-nondeterminism-1.14.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/k7yvxc867myw9g67v0h7a0915sn0pdwf-uplink.NET.Mac-2.13.3484&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/b8ljihnpcxjazvp5k25axi2fz2kfn5jf-uplink.NET.Win-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/dhyb3nk6qmx2bn7b3bifl5bpwblvhxyw-xmlstarlet-1.6.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hc3aridrxjxppz0lmg1gp7lm39a8bppc-nuget-package-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8lmd42jysj99adcq4v7sq67pxy65fgwp-dotnet-aspnetcore-runtime-wrapped-10.0.11&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jgmbglzwg4xb6281nkxs6jfcsl99669r-dotnet-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5sd4vksvp2xjwlk43ivkqz79cwbiyg0n-dotnet-sdk-wrapped-10.0.400&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/2k2i4n4l1pjjnrdp48jjbrrfwvbyhlgv-models-dev-sdk-v0.0.5-unstable-2026-08-13/dist/_api.json (184 providers, 6293 models)
building Kilo Console
$ vite build
/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/bash: /nix/var/nix/builds/nix-90415-2139130029/source/packages/kilo-console/node_modules/.bin/vite: /usr/bin/env: bad interpreter: Operation not permitted
error: script &quot;build&quot; exited with code 126
88 |     stdout: &quot;inherit&quot;,
89 |     stderr: &quot;inherit&quot;,
90 |     windowsHide: true,
91 |   })
92 |   const code = await proc.exited
93 |   if (code !== 0) throw new Error(`Kilo Console build failed with exit code ${code}`)
                                 ^
error: Kilo Console build failed with exit code 126
      at buildKiloConsole (/nix/var/nix/builds/nix-90415-2139130029/source/packages/opencode/script/build.ts:93:29)

Bun v1.3.13 (macOS arm64)</pre>
