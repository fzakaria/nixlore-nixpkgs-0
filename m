From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whistle: 2.10.2 -> 2.10.10
Date: Wed, 17 Jun 2026 22:18:36 +0000
Message-ID: <532151.c4736029910@nixpkgs.nixlore.dev>
In-Reply-To: <532151@nixpkgs.nixlore.dev>
References: <532151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532151#issuecomment-4736029910
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
node:events:487
      throw er; // Unhandled 'error' event
      ^

Error: spawn node ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:287:19)
    at onErrorNT (node:internal/child_process:508:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
Emitted 'error' event on ChildProcess instance at:
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)
    at onErrorNT (node:internal/child_process:508:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'spawn node',
  path: 'node',
  spawnargs: [
    '--tls-min-v1.0',
    '--max-http-header-size=256000',
    '--max-semi-space-size=64',
    '/nix/store/gprwi0ygdla910ikj925am8axn88l29i-whistle-2.10.3/lib/node_modules/whistle/node_modules/starting/lib/bootstrap.js',
    'run',
    '/nix/store/gprwi0ygdla910ikj925am8axn88l29i-whistle-2.10.3/lib/node_modules/whistle/index.js',
    '--data',
    '%7B%22__maxHttpHeaderSize%22%3A0%2C%22clearPreOptions%22%3Afalse%2C%22noGlobalPlugins%22%3Afalse%2C%22port%22%3A%228888%22%7D'
  ]
}
```
