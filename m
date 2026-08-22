From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Sat, 22 Aug 2026 05:51:49 +0000
Message-ID: <519796.c5378291646@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-5378291646
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519796`
Commit: `a48a7024e4fe3ad03eb43464460c02a11ef785cf`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- cyberstrike
- kilo
- mystmd

  :white_check_mark: 27 packages built:

- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- context-mode
- duplicati
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- gowebly
- handy
- hunk
- iloader
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- opencode
- opencode-desktop
- swagger-typescript-api
- vimPlugins.kulala-nvim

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
    at /nix/var/nix/b/664ays567m7k2ja805fas0c4il/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.4.0 (macOS arm64)</pre>

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/blydgk699l7ar6namdiqs01p4yc66q3p-models-dev-sdk-v0.0.5-unstable-2026-08-13/dist/_api.json (184 providers, 6293 models)
building Kilo Console
$ vite build
env: node: No such file or directory
error: script &quot;build&quot; exited with code 127
88 |     stdout: &quot;inherit&quot;,
89 |     stderr: &quot;inherit&quot;,
90 |     windowsHide: true,
91 |   })
92 |   const code = await proc.exited
93 |   if (code !== 0) throw new Error(`Kilo Console build failed with exit code ${code}`)
                                 ^
error: Kilo Console build failed with exit code 127
      at buildKiloConsole (/nix/var/nix/b/7vjn6rq26rvyip7hr05ywv1c4q/source/packages/opencode/script/build.ts:93:29)

Bun v1.4.0 (macOS arm64)</pre>

mystmd
<pre>myst-to-typst:build: error: script &quot;build&quot; exited with code 1
myst-roles:build: [clean] $ rimraf dist
myst-roles:build: [clean] /nix/store/szpwxfkbnw35ayiav64w8vxipsf6viwl-bash-5.3p15/bin/bash: line 1: rimraf: command not found
myst-roles:build: [clean] error: script &quot;clean&quot; exited with code 127
myst-templates:build: error: script &quot;build&quot; exited with code 1
myst-directives:build: ERROR: command finished with error: command (/nix/var/nix/b/1w6137d40vdbx1h4b0wc1g68i9/source/packages/myst-directives) /nix/store/65g0vhkh5mx6fsdncm5a9jg2c3g6mvi0-bun-1.4.0/bin/bun run build exited (1)
myst-templates:build: ERROR: command finished with error: command (/nix/var/nix/b/1w6137d40vdbx1h4b0wc1g68i9/source/packages/myst-templates) /nix/store/65g0vhkh5mx6fsdncm5a9jg2c3g6mvi0-bun-1.4.0/bin/bun run build exited (1)
myst-to-typst:build: ERROR: command finished with error: command (/nix/var/nix/b/1w6137d40vdbx1h4b0wc1g68i9/source/packages/myst-to-typst) /nix/store/65g0vhkh5mx6fsdncm5a9jg2c3g6mvi0-bun-1.4.0/bin/bun run build exited (1)
myst-directives#build: command (/nix/var/nix/b/1w6137d40vdbx1h4b0wc1g68i9/source/packages/myst-directives) /nix/store/65g0vhkh5mx6fsdncm5a9jg2c3g6mvi0-bun-1.4.0/bin/bun run build exited (1)
myst-templates#build: command (/nix/var/nix/b/1w6137d40vdbx1h4b0wc1g68i9/source/packages/myst-templates) /nix/store/65g0vhkh5mx6fsdncm5a9jg2c3g6mvi0-bun-1.4.0/bin/bun run build exited (1)
myst-to-typst#build: command (/nix/var/nix/b/1w6137d40vdbx1h4b0wc1g68i9/source/packages/myst-to-typst) /nix/store/65g0vhkh5mx6fsdncm5a9jg2c3g6mvi0-bun-1.4.0/bin/bun run build exited (1)

 Tasks:    10 successful, 20 total
Cached:    0 cached, 20 total
  Time:    7.467s
Failed:    myst-directives#build, myst-templates#build, myst-to-typst#build

    ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
error: script &quot;build&quot; exited with code 1</pre>
