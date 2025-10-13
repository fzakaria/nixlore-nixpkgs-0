From: "nathanregner" <nathanregner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-language-service-cli: 3.5.0 -> 3.5.0-unstable-2025-07-17
Date: Mon, 13 Oct 2025 23:27:32 +0000
Message-ID: <426237.c3399390158@nixpkgs.nixlore.dev>
In-Reply-To: <426237@nixpkgs.nixlore.dev>
References: <426237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426237#issuecomment-3399390158
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426237`
Commit: `10a7b3cc34bebf17c29fe30dff0f5cf8c58857ea`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graphql-language-service-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- graphql-language-service-cli

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- graphql-language-service-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- graphql-language-service-cli

---

Error logs: `x86_64-darwin`

graphql-language-service-cli
<pre>➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! stack at ChildProcess.<anonymous> (/nix/var/nix/builds/nix-2094-1170033458/source/node_modules/node-gyp/lib/configure.js:317:18)
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! stack at ChildProcess.emit (node:events:519:28)
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! System Darwin 24.6.0
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! command "/nix/store/k400m590nxzdzjh3knhygrx9dvwymj0b-nodejs-22.19.0/bin/node" "/nix/var/nix/builds/nix-2094-1170033458/source/node_modules/.bin/node-gyp" "rebuild"
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! cwd /nix/var/nix/builds/nix-2094-1170033458/source/node_modules/keytar
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! node -v v22.19.0
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! node-gyp -v v11.2.0
➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! not ok
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0009---build_failedYN00098;;: │ keytar@npm:7.9.0 couldn't be built successfully (exit code 1, logs can be found here: /nix/var/nix/builds/nix-2094-1170033458/xfs-6f4f4337/build.log)
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ fetch-mock@npm:6.5.2 must be built because it never has been before or the last one failed
➤ YN0000: │ fetch-mock@npm:6.5.2 STDOUT Have some ❤️  for fetch-mock? Why not donate to my charity of choice:
➤ YN0000: │ fetch-mock@npm:6.5.2 STDOUT  > https://www.justgiving.com/fundraising/rhys-evans-walk
➤ YN0000: │ fetch-mock@npm:6.5.2 STDOUT
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ graphiql-monorepo@workspace:. must be built because it never has been before or the last one failed
➤ YN0000: │ graphiql-monorepo@workspace:. STDOUT patch-package 7.0.2
➤ YN0000: │ graphiql-monorepo@workspace:. STDOUT Applying patches...
➤ YN0000: │ graphiql-monorepo@workspace:. STDOUT @changesets/assemble-release-plan@6.0.3 ✔
➤ YN0000: └ Completed in 5s 502ms
➤ YN0000: · Failed with errors in 7s 587ms</pre>
