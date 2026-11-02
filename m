From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: unpin node
Date: Mon, 02 Nov 2026 18:08:05 +0000
Message-ID: <581825.r5741096729@nixpkgs.nixlore.dev>
In-Reply-To: <581825@nixpkgs.nixlore.dev>
References: <581825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581825#pullrequestreview-5741096729
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Outputs are almost identical, except for an impurity that will be fixed with https://github.com/NixOS/nixpkgs/pull/556271

```
--- /nix/store/fl6w81baag3z1qkvdrvc8xzfra1srq8h-astro-language-server-2.16.10
+++ /nix/store/wkshy04bdnawxkqc0jl15dw5v470bgk8-astro-language-server-2.16.10
│   --- /nix/store/fl6w81baag3z1qkvdrvc8xzfra1srq8h-astro-language-server-2.16.10/lib
├── +++ /nix/store/wkshy04bdnawxkqc0jl15dw5v470bgk8-astro-language-server-2.16.10/lib
│ │   --- /nix/store/fl6w81baag3z1qkvdrvc8xzfra1srq8h-astro-language-server-2.16.10/lib/node_modules
│ ├── +++ /nix/store/wkshy04bdnawxkqc0jl15dw5v470bgk8-astro-language-server-2.16.10/lib/node_modules
│ │ │   --- /nix/store/fl6w81baag3z1qkvdrvc8xzfra1srq8h-astro-language-server-2.16.10/lib/node_modules/astro-language-server
│ │ ├── +++ /nix/store/wkshy04bdnawxkqc0jl15dw5v470bgk8-astro-language-server-2.16.10/lib/node_modules/astro-language-server
│ │ │ │   --- /nix/store/fl6w81baag3z1qkvdrvc8xzfra1srq8h-astro-language-server-2.16.10/lib/node_modules/astro-language-server/node_modules
│ │ │ ├── +++ /nix/store/wkshy04bdnawxkqc0jl15dw5v470bgk8-astro-language-server-2.16.10/lib/node_modules/astro-language-server/node_modules
│ │ │ │ │   --- /nix/store/fl6w81baag3z1qkvdrvc8xzfra1srq8h-astro-language-server-2.16.10/lib/node_modules/astro-language-server/node_modules/.modules.yaml
│ │ │ │ ├── +++ /nix/store/wkshy04bdnawxkqc0jl15dw5v470bgk8-astro-language-server-2.16.10/lib/node_modules/astro-language-server/node_modules/.modules.yaml
│ │ │ │ │ ├── Pretty-printed
│ │ │ │ │ │┄ Similarity: 0.9375%
│ │ │ │ │ │┄ Differences: {"'prunedAt'": "'Mon, 02 Nov 2026 18:03:34 GMT'", "'storeDir'": "'/build/tmp.KvnVtIGlt3/v11'"}
│ │ │ │ │ │ @@ -422,15 +422,15 @@
│ │ │ │ │ │          "optionalDependencies": true
│ │ │ │ │ │      },
│ │ │ │ │ │      "injectedDeps": {},
│ │ │ │ │ │      "layoutVersion": 5,
│ │ │ │ │ │      "nodeLinker": "isolated",
│ │ │ │ │ │      "packageManager": "pnpm@11.27.0",
│ │ │ │ │ │      "pendingBuilds": [],
│ │ │ │ │ │ -    "prunedAt": "Fri, 30 Oct 2026 11:49:04 GMT",
│ │ │ │ │ │ +    "prunedAt": "Mon, 02 Nov 2026 18:03:34 GMT",
│ │ │ │ │ │      "publicHoistPattern": [
│ │ │ │ │ │          "@astrojs/db"
│ │ │ │ │ │      ],
│ │ │ │ │ │      "skipped": [
│ │ │ │ │ │          "@cloudflare/workerd-darwin-64@1.20260415.1",
│ │ │ │ │ │          "@cloudflare/workerd-darwin-arm64@1.20260415.1",
│ │ │ │ │ │          "@cloudflare/workerd-linux-arm64@1.20260415.1",
│ │ │ │ │ │ @@ -571,11 +571,11 @@
│ │ │ │ │ │          "lightningcss-linux-arm-gnueabihf@1.32.0",
│ │ │ │ │ │          "lightningcss-linux-arm64-gnu@1.32.0",
│ │ │ │ │ │          "lightningcss-linux-arm64-musl@1.32.0",
│ │ │ │ │ │          "lightningcss-linux-x64-musl@1.32.0",
│ │ │ │ │ │          "lightningcss-win32-arm64-msvc@1.32.0",
│ │ │ │ │ │          "lightningcss-win32-x64-msvc@1.32.0"
│ │ │ │ │ │      ],
│ │ │ │ │ │ -    "storeDir": "/build/tmp.05ZO62LE3W/v11",
│ │ │ │ │ │ +    "storeDir": "/build/tmp.KvnVtIGlt3/v11",
│ │ │ │ │ │      "virtualStoreDir": ".pnpm",
│ │ │ │ │ │      "virtualStoreDirMaxLength": 120
│ │ │ │ │ │  }
│ │ │ │ │   --- /nix/store/fl6w81baag3z1qkvdrvc8xzfra1srq8h-astro-language-server-2.16.10/lib/node_modules/astro-language-server/node_modules/.pnpm-workspace-state-v1.json
│ │ │ │ ├── +++ /nix/store/wkshy04bdnawxkqc0jl15dw5v470bgk8-astro-language-server-2.16.10/lib/node_modules/astro-language-server/node_modules/.pnpm-workspace-state-v1.json
│ │ │ │ │ ├── Pretty-printed
│ │ │ │ │ │┄ Similarity: 0.9%
│ │ │ │ │ │┄ Differences: {"'lastValidatedTimestamp'": '1793642615027'}
│ │ │ │ │ │ @@ -1,10 +1,10 @@
│ │ │ │ │ │  {
│ │ │ │ │ │      "filteredInstall": true,
│ │ │ │ │ │ -    "lastValidatedTimestamp": 1793360944273,
│ │ │ │ │ │ +    "lastValidatedTimestamp": 1793642615027,
│ │ │ │ │ │      "pnpmfiles": [],
│ │ │ │ │ │      "projects": {
│ │ │ │ │ │          "/build/source": {
│ │ │ │ │ │              "name": "root",
│ │ │ │ │ │              "version": "0.0.0"
│ │ │ │ │ │          },
│ │ │ │ │ │          "/build/source/benchmark": {
```

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
