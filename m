From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.15.0 -> 2.19.5
Date: Thu, 07 May 2026 11:41:47 +0000
Message-ID: <517583.c4396785943@nixpkgs.nixlore.dev>
In-Reply-To: <517583@nixpkgs.nixlore.dev>
References: <517583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517583#issuecomment-4396785943
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me:

```console
n8n> @n8n/design-system:build: > @n8n/design-system@2.19.0 build /build/source/packages/frontend/@n8n/design-system
n8n> @n8n/design-system:build: > vite build
n8n> @n8n/design-system:build:
n8n> @n8n/design-system:build: vite v8.0.2 building client environment for production...
n8n> @n8n/design-system:build: Browserslist: browsers data (caniuse-lite) is 12 months old. Please run:
n8n> @n8n/design-system:build:   npx update-browserslist-db@latest
n8n> @n8n/design-system:build:   Why you should do it regularly: https://github.com/browserslist/update-db#readme
n8n> @n8n/design-system:build: node:events:486
n8n> @n8n/design-system:build:       throw er; // Unhandled 'error' event
n8n> @n8n/design-system:build:       ^
n8n> @n8n/design-system:build:
n8n> @n8n/design-system:build: Error: spawn /build/source/node_modules/.pnpm/sass-embedded-linux-x64@1.98.0/node_modules/sass-embedded-linux-x64/dart-sass/src/dart ENOENT
n8n> @n8n/design-system:build:     at ChildProcess._handle.onexit (node:internal/child_process:286:19)
n8n> @n8n/design-system:build:     at onErrorNT (node:internal/child_process:484:16)
n8n> @n8n/design-system:build:     at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
n8n> @n8n/design-system:build: Emitted 'error' event on ChildProcess instance at:
n8n> @n8n/design-system:build:     at ChildProcess._handle.onexit (node:internal/child_process:292:12)
n8n> @n8n/design-system:build:     at onErrorNT (node:internal/child_process:484:16)
n8n> @n8n/design-system:build:     at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
n8n> @n8n/design-system:build:   errno: -2,
n8n> @n8n/design-system:build:   code: 'ENOENT',
n8n> @n8n/design-system:build:   syscall: 'spawn /build/source/node_modules/.pnpm/sass-embedded-linux-x64@1.98.0/node_modules/sass-embedded-linux-x64/dart-sass/src/dart',
n8n> @n8n/design-system:build:   path: '/build/source/node_modules/.pnpm/sass-embedded-linux-x64@1.98.0/node_modules/sass-embedded-linux-x64/dart-sass/src/dart',
n8n> @n8n/design-system:build:   spawnargs: [
n8n> @n8n/design-system:build:     '/build/source/node_modules/.pnpm/sass-embedded-linux-x64@1.98.0/node_modules/sass-embedded-linux-x64/dart-sass/src/sass.snapshot',
n8n> @n8n/design-system:build:     '--embedded'
n8n> @n8n/design-system:build:   ]
n8n> @n8n/design-system:build: }
n8n> @n8n/design-system:build:
n8n> @n8n/design-system:build: Node.js v24.14.1
n8n> @n8n/design-system:build: transforming... ELIFECYCLE  Command failed with exit code 1.
n8n> n8n-workflow:build:  ELIFECYCLE  Command failed.
n8n>  ERROR  @n8n/design-system#build: command (/build/source/packages/frontend/@n8n/design-system) /nix/store/4yfpaak9jcmls1hzybqxb1yh8wipr4id-pnpm-10.33.2/bin/pnpm run build exited (1)
n8n>
n8n>  Tasks:    19 successful, 21 total
n8n> Cached:    0 cached, 21 total
n8n>   Time:    9.018s
n8n> Failed:    @n8n/design-system#build
n8n>
      ERROR  run failed: command  exited (1)
n8n>  ELIFECYCLE  Command failed with exit code 1.
```
