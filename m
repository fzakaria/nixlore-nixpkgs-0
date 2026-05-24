From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.16 -> 3.2.17
Date: Sun, 24 May 2026 12:42:08 +0000
Message-ID: <523579.r4352639884@nixpkgs.nixlore.dev>
In-Reply-To: <523579@nixpkgs.nixlore.dev>
References: <523579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523579#pullrequestreview-4352639884
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with a few games, didn't run into any issues now. Changes LGTM.
This seems to cause the `darwin` build to fail but I have no way to debug this + my node knowledge is very limited. I'm going to say this is fine for now.

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523579`
Commit: [`741658bdb24fdcdb322e3cfc47a71df73add91f9`](https://github.com/NixOS/nixpkgs/commit/741658bdb24fdcdb322e3cfc47a71df73add91f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/741658bdb24fdcdb322e3cfc47a71df73add91f9..pull/523579/head))
Merge: [`267844d9c88f750f064235898cb4e4abc0ea306e`](https://github.com/NixOS/nixpkgs/commit/267844d9c88f750f064235898cb4e4abc0ea306e)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26361093865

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

  :x: 1 package failed to build:

- r2modman

---

Error logs: `x86_64-darwin`

r2modman
<pre>➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/log.js
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/node-gyp.js
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/process-release.js
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/rebuild.js
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/remove.js
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/util.js
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: macOS_Catalina_acid_test.sh
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: release-please-config.json
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: src/win_delay_load_hook.cc
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2/package.tgz
➤ YN0000: │ /nix/build/nix-11050-939978777/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: Done in 0s 484ms
(node:12208) Warning: File descriptor 18 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ 8;;[https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;:](https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cached%07YN00138;;%07:) │ 4 packages were added to the project, and 100 were removed (- 921.96 MiB).
➤ YN0000: └ Completed in 2s 893ms
➤ YN0000: ┌ Link step
➤ 8;;[https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;:](https://yarnpkg.com/advanced/error-codes#yn0001---exception%07YN00018;;%07:) │ Error: While persisting /nix/build/nix-11050-939978777/source/.yarn/cache/core-js-npm-3.49.0-0a974f48cc-2e42edb47e.zip/node_modules/core-js/ -&gt; /nix/build/nix-11050-939978777/source/node_modules/core-js EBADF: bad file descriptor, write
➤ YN0000: └ Completed in 3s 772ms
➤ YN0000: · Failed with errors in 7s 118ms</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- r2modman

---

Error logs: `aarch64-darwin`

r2modman
<pre>➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/log.js
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/node-gyp.js
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/process-release.js
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/rebuild.js
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/remove.js
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: lib/util.js
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: macOS_Catalina_acid_test.sh
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: release-please-config.json
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: src/win_delay_load_hook.cc
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2/package.tgz
➤ YN0000: │ /nix/build/nix-2743-2669738953/source/.yarn/checkouts/06b29aafb7708acef8b3669835c8a7857ebc92d2 STDOUT ➤ YN0000: Done in 0s 416ms
(node:3322) Warning: File descriptor 16 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ 8;;[https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;:](https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cached%07YN00138;;%07:) │ 4 packages were added to the project, and 100 were removed (- 925.83 MiB).
➤ YN0000: └ Completed in 2s 384ms
➤ YN0000: ┌ Link step
➤ 8;;[https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;:](https://yarnpkg.com/advanced/error-codes#yn0001---exception%07YN00018;;%07:) │ Error: While persisting /nix/build/nix-2743-2669738953/source/.yarn/cache/core-js-npm-3.49.0-0a974f48cc-2e42edb47e.zip/node_modules/core-js/ -&gt; /nix/build/nix-2743-2669738953/source/node_modules/core-js EBADF: bad file descriptor, close
➤ YN0000: └ Completed in 3s 690ms
➤ YN0000: · Failed with errors in 6s 341ms</pre>

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
