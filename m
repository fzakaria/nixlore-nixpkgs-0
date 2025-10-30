From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.7.8 -> 0.7.9
Date: Thu, 30 Oct 2025 14:52:42 +0000
Message-ID: <456966.c3468428687@nixpkgs.nixlore.dev>
In-Reply-To: <456966@nixpkgs.nixlore.dev>
References: <456966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456966#issuecomment-3468428687
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> npm error Error: ENOENT: no such file or directory, rename '/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz.downloading' -> '/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz'
> npm error     at async Object.rename (node:internal/fs/promises:786:10)
> npm error     at async WriteStream.<anonymous> (/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/mongodb-memory-server-core/lib/util/MongoBinaryDownload.js:314:21) {
> npm error   errno: -2,
> npm error   code: 'ENOENT',
> npm error   syscall: 'rename',
> npm error   path: '/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz.downloading',
> npm error   dest: '/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz'
> npm error }
> npm error
> npm error Node.js v22.20.0
> npm error A complete log of this run can be found in: /nix/var/nix/builds/nix-44831-2615041524/cache/_logs/2025-10-30T14_48_38_637Z-debug-0.log

I'm not familiar with this, but to me it looks like it's unrelated to the librechat derivation?
