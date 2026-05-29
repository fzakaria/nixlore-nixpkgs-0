From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] r2modman: 3.2.16 -> 3.2.17
Date: Fri, 29 May 2026 20:32:58 +0000
Message-ID: <525694.c4579637082@nixpkgs.nixlore.dev>
In-Reply-To: <525694@nixpkgs.nixlore.dev>
References: <525694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525694#issuecomment-4579637082
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525694`
Commit: [`295cee7871ccd0b5f092aafa7c34d5df3a950a2f`](https://github.com/NixOS/nixpkgs/commit/295cee7871ccd0b5f092aafa7c34d5df3a950a2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/295cee7871ccd0b5f092aafa7c34d5df3a950a2f..pull/525694/head))
Merge: [`749aa1a18e23265e47a44b06ca976369711d1811`](https://github.com/NixOS/nixpkgs/commit/749aa1a18e23265e47a44b06ca976369711d1811)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26660226189

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- r2modman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- r2modman

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- r2modman

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- r2modman

---

Error logs: `aarch64-darwin`

r2modman
<pre>➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/log.js
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/node-gyp.js
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/process-release.js
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/rebuild.js
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/remove.js
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/util.js
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: macOS_Catalina_acid_test.sh
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: release-please-config.json
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: src/win_delay_load_hook.cc
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2/package.tgz
➤ YN0000: │ /nix/build/nix-3728-3103964105/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: Done in 0s 893ms
(node:4805) Warning: File descriptor 19 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ 8;;[https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;:](https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cached%07YN00138;;%07:) │ 4 packages were added to the project, and 100 were removed (- 925.83 MiB).
➤ YN0000: └ Completed in 3s 411ms
➤ YN0000: ┌ Link step
➤ 8;;[https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;:](https://yarnpkg.com/advanced/error-codes#yn0001---exception%07YN00018;;%07:) │ Error: While persisting /nix/build/nix-3728-3103964105/source/.yarn/cache/highlight.js-npm-10.7.3-247e67d5c0-073837eaf8.zip/node_modules/highlight.js/ -&gt; /nix/build/nix-3728-3103964105/source/node_modules/highlight.js EBADF: bad file descriptor, write
➤ YN0000: └ Completed in 3s 526ms
➤ YN0000: · Failed with errors in 7s 367ms</pre>
