From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Sat, 22 Aug 2026 17:16:46 +0000
Message-ID: <519796.c5381629847@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-5381629847
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519796`
Commit: `a48a7024e4fe3ad03eb43464460c02a11ef785cf`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- anytype
- kilo

  :white_check_mark: 36 packages built:

- atuin-desktop
- balatro-mod-manager
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- context-mode
- convertx
- cyberstrike
- duplicati
- equibop
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- goofcord
- gowebly
- handy
- home-assistant-custom-lovelace-modules.navbar-card
- hunk
- iloader
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- mystmd
- opencode
- opencode-desktop
- surrealist
- swagger-typescript-api
- vimPlugins.kulala-nvim
- windmill

---

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/2b6wipx63yg60z4hqr01ml04ifwr07mq-models-dev-sdk-v0.0.5-unstable-2026-08-13/dist/_api.json (184 providers, 6293 models)
building Kilo Console
$ vite build
/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash: /build/source/packages/kilo-console/node_modules/.bin/vite: /usr/bin/env: bad interpreter: No such file or directory
error: script &quot;build&quot; exited with code 126
88 |     stdout: &quot;inherit&quot;,
89 |     stderr: &quot;inherit&quot;,
90 |     windowsHide: true,
91 |   })
92 |   const code = await proc.exited
93 |   if (code !== 0) throw new Error(`Kilo Console build failed with exit code ${code}`)
                                 ^
error: Kilo Console build failed with exit code 126
      at buildKiloConsole (/build/source/packages/opencode/script/build.ts:93:29)

Bun v1.4.0 (Linux x64)</pre>
