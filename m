From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.9.0 -> 0.10.0
Date: Wed, 05 Aug 2026 22:52:19 +0000
Message-ID: <549678.c5198301252@nixpkgs.nixlore.dev>
In-Reply-To: <549678@nixpkgs.nixlore.dev>
References: <549678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549678#issuecomment-5198301252
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549678`
Commit: `2052e1d67efd8be8f52f8637fbfe8e6e3c3b07a9`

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

  :x: 9 packages failed to build:

- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- cyberstrike
- duplicati
- kilo

  :white_check_mark: 30 packages built:

- alt-tab-macos
- amp-cli
- atuin-desktop
- bun
- codegraph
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
    at /nix/var/nix/builds/nix-33305-2870270269/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.3.13 (macOS arm64)</pre>

duplicati
<pre>copying path &#x27;/nix/store/mfj2s12f4kvgxgm7kx8k4vy0pcwjchb5-perl5.42.0-SUPER-1.20190531&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5l2hn951anx6gvqygawvgr9kiy9z4fp9-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-10.0.10&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/scgkyqyy306f3w9yda2pmllgksr8z73s-sigtool-0.1.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/q4bc0asxr04svjbj1xc81bij85rby5ni-perl5.42.0-Test-MockModule-0.177.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/pqnybif29yb81zx3gwld8ig1wyy256h7-dotnet-sdk-10.0.302&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bpxgwfya7zq099pjivhmx70xiwlms5xp-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/xr0fdgagf6fcy1rimxp8nql59milaw75-perl5.42.0-Archive-Zip-1.68&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/37f63nfvlmnafknrgyimms9prvfyr0sc-sqlite-net-pcl-1.7.335&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vjdwyrgi6zb5jlvbb1cr8hki8j6f25zx-perl5.42.0-strip-nondeterminism-1.14.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/p0fzp2sxj0pdi63f754dc173krs8k1c3-sqlite-net-pcl-1.9.172&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3hf1q3d3z27dm7j25wl4gqkn50jf1ji6-uplink.NET-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0ws4y7p2wssq6z01v7yjnvrprqp2xxzg-uplink.NET.Linux-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9lcxsphcvx5fy2kwmzvfkp5dd4h1j3rw-uplink.NET.Mac-2.13.3484&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jgq18hzsk4la36f700zff8dngq705090-uplink.NET.Win-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/w2nsjqf29iyp1329icn9lx0rh4k339c2-xmlstarlet-1.6.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/adcfi905lahkhgfbslwssbw9qcsf1gdh-zip-3.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/1dj0d6wmwvnyim99ray5hpwd7g735k75-nuget-package-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zjjr75x9cbf2ghalblw3bkjbqsqys3kb-dotnet-aspnetcore-runtime-wrapped-10.0.10&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/rxn232cxcilfa5kjr2nagj03r82z8p4j-dotnet-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ainnnj1y5ibcagbg37q2ria76gsld5yp-dotnet-sdk-wrapped-10.0.302&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/fkhf8m0xslfb3x513bvnb97likrjias9-models-dev-sdk-v0.0.5-unstable-2026-08-04/dist/_api.json (178 providers, 6022 models)
building Kilo Console
$ vite build
/nix/store/9gm5a7hzhyzx979l4r3plzyq36544cyq-bash-5.3p15/bin/bash: /nix/var/nix/builds/nix-79930-332576281/source/packages/kilo-console/node_modules/.bin/vite: /usr/bin/env: bad interpreter: Operation not permitted
error: script &quot;build&quot; exited with code 126
88 |     stdout: &quot;inherit&quot;,
89 |     stderr: &quot;inherit&quot;,
90 |     windowsHide: true,
91 |   })
92 |   const code = await proc.exited
93 |   if (code !== 0) throw new Error(`Kilo Console build failed with exit code ${code}`)
                                 ^
error: Kilo Console build failed with exit code 126
      at buildKiloConsole (/nix/var/nix/builds/nix-79930-332576281/source/packages/opencode/script/build.ts:93:29)

Bun v1.3.13 (macOS arm64)</pre>
