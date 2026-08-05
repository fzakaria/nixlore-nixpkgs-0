From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev,opencode: generate JSON schema of model ids patch opencode schema to point to local version
Date: Wed, 05 Aug 2026 16:02:26 +0000
Message-ID: <549513.c5194181378@nixpkgs.nixlore.dev>
In-Reply-To: <549513@nixpkgs.nixlore.dev>
References: <549513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549513#issuecomment-5194181378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549513`
Commit: `ee98ed60477a1350992ce950d232a21002f29744`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kilo

  :white_check_mark: 4 packages built:

- cyberstrike
- models-dev
- opencode
- opencode-desktop

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cyberstrike
- kilo

  :white_check_mark: 3 packages built:

- models-dev
- opencode
- opencode-desktop

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- cyberstrike
- kilo

  :white_check_mark: 3 packages built:

- models-dev
- opencode
- opencode-desktop

---

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/rn8pkk8lq0xn769hcd1k06aa2km20mhn-models-dev-sdk-v0.0.5-unstable-2026-08-04/dist/_api.json (178 providers, 6022 models)
building Kilo Console
$ vite build
/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash: /build/source/packages/kilo-console/node_modules/.bin/vite: /usr/bin/env: bad interpreter: No such file or directory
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

Bun v1.3.13 (Linux x64)</pre>

---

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
building cyberstrike-linux-arm64
11227 | var module = await import(`@opentui/core-${process.platform}-${process.arch}/index.ts`);
                                  ^
error: Could not resolve: &quot;@opentui/core-linux-arm64/index.ts&quot;. Maybe you need to &quot;bun install&quot;?
    at /build/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.3.13 (Linux arm64)</pre>

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/q7s0514gfnjd3ppn9cjyaag1qq5rvj30-models-dev-sdk-v0.0.5-unstable-2026-08-04/dist/_api.json (178 providers, 6022 models)
building Kilo Console
$ vite build
/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/bash: /build/source/packages/kilo-console/node_modules/.bin/vite: /usr/bin/env: bad interpreter: No such file or directory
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

Bun v1.3.13 (Linux arm64)</pre>

---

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
    at /nix/var/nix/builds/nix-57469-2252561354/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.3.13 (macOS arm64)</pre>

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/03spgdlvp4gq74a0q629fjypd6ag22bl-models-dev-sdk-v0.0.5-unstable-2026-08-04/dist/_api.json (178 providers, 6022 models)
building Kilo Console
$ vite build
/nix/store/9gm5a7hzhyzx979l4r3plzyq36544cyq-bash-5.3p15/bin/bash: /nix/var/nix/builds/nix-57430-149200338/source/packages/kilo-console/node_modules/.bin/vite: /usr/bin/env: bad interpreter: Operation not permitted
error: script &quot;build&quot; exited with code 126
88 |     stdout: &quot;inherit&quot;,
89 |     stderr: &quot;inherit&quot;,
90 |     windowsHide: true,
91 |   })
92 |   const code = await proc.exited
93 |   if (code !== 0) throw new Error(`Kilo Console build failed with exit code ${code}`)
                                 ^
error: Kilo Console build failed with exit code 126
      at buildKiloConsole (/nix/var/nix/builds/nix-57430-149200338/source/packages/opencode/script/build.ts:93:29)

Bun v1.3.13 (macOS arm64)</pre>
