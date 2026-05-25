From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] akkoma-admin-fe: use cctools libtool on darwin to fix node-sass build
Date: Mon, 25 May 2026 06:13:13 +0000
Message-ID: <523864.c4531986421@nixpkgs.nixlore.dev>
In-Reply-To: <523864@nixpkgs.nixlore.dev>
References: <523864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523864#issuecomment-4531986421
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523864`
Commit: [`d5ca66cf8833136740f2e204e87c900d90c1d392`](https://github.com/NixOS/nixpkgs/commit/d5ca66cf8833136740f2e204e87c900d90c1d392) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5ca66cf8833136740f2e204e87c900d90c1d392..pull/523864/head))
Merge: [`28a63b8f330102819a41f2fa7d07cf56ded8711e`](https://github.com/NixOS/nixpkgs/commit/28a63b8f330102819a41f2fa7d07cf56ded8711e)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/26386137610

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- akkoma-admin-fe

---

akkoma-admin-fe
<pre>➤ YN0000: │ /nix/build/nix-3112-1983745449/source/.yarn/checkouts/fde64d0bedb524e4495f3121dce518b94ad5852b STDOUT ➤ YN0000: test/squire.spec.js
➤ YN0000: │ /nix/build/nix-3112-1983745449/source/.yarn/checkouts/fde64d0bedb524e4495f3121dce518b94ad5852b STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-3112-1983745449/source/.yarn/checkouts/fde64d0bedb524e4495f3121dce518b94ad5852b/package.tgz
➤ YN0000: │ /nix/build/nix-3112-1983745449/source/.yarn/checkouts/fde64d0bedb524e4495f3121dce518b94ad5852b STDOUT ➤ YN0000: Done in 0s 83ms
(node:3530) Warning: File descriptor 18 opened in unmanaged mode twice
(node:3530) Warning: File descriptor 18 closed but not opened in unmanaged mode
(node:3530) Warning: File descriptor 18 opened in unmanaged mode twice
(node:3530) Warning: File descriptor 18 closed but not opened in unmanaged mode
➤ YN0000: └ Completed in 9s 155ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ Error: While persisting /nix/build/nix-3112-1983745449/source/.yarn/cache/prompts-npm-2.4.2-f5d25d5eea-d8fd1fe638.zip/node_modules/prompts/ -&gt; /nix/build/nix-3112-1983745449/source/node_modules/prompts EINVAL: invalid argument, copyfile &#x27;/node_modules/prompts/lib/elements/date.js&#x27; -&gt; &#x27;/nix/build/nix-3112-1983745449/source/node_modules/prompts/lib/elements/date.js&#x27;
    at s (/nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:53565)
    at async makeCallPromise.async.subPath (/nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:53912)
    at async Kn.makeCallPromise (/nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:59010)
    at async /nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:53874
    at async /nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:58996
    at async Kn.getZipPromise (/nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:60758)
    at async Kn.makeCallPromise (/nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:58948)
    at async Kn.copyFilePromise (/nix/store/y01zndzzvnrgizg38gxcjiy74zhnqrnv-yarn-berry-offline-3.8.7/bin/yarn:314:53685)
➤ YN0000: └ Completed in 9s 68ms
➤ YN0000: Failed with errors in 18s 684ms</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- akkoma-admin-fe

---

akkoma-admin-fe
<pre>(node:18265) Warning: File descriptor 22 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
(node:18265) Warning: File descriptor 20 closed but not opened in unmanaged mode
(node:18265) Warning: File descriptor 22 opened in unmanaged mode twice
(node:18265) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:18265) Warning: File descriptor 20 opened in unmanaged mode twice
(node:18265) Warning: File descriptor 20 closed but not opened in unmanaged mode
➤ YN0000: └ Completed in 8s 478ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ Error: While persisting /nix/build/nix-17433-3794518599/source/.yarn/cache/y18n-npm-5.0.8-5f3a0a7e62-54f0fb9562.zip/node_modules/y18n/ -&gt; /nix/build/nix-17433-3794518599/source/node_modules/sass-graph/node_modules/y18n EINVAL: invalid argument, copyfile &#x27;/node_modules/y18n/index.mjs&#x27; -&gt; &#x27;/nix/build/nix-17433-3794518599/source/node_modules/sass-graph/node_modules/y18n/index.mjs&#x27;
    at s (/nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:53565)
    at async makeCallPromise.async.subPath (/nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:53912)
    at async Kn.makeCallPromise (/nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:59010)
    at async /nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:53874
    at async /nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:58996
    at async Kn.getZipPromise (/nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:60758)
    at async Kn.makeCallPromise (/nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:58948)
    at async Kn.copyFilePromise (/nix/store/hwkchbwwral495kk382v31z706jrd094-yarn-berry-offline-3.8.7/bin/yarn:314:53685)
➤ YN0000: └ Completed in 4s 912ms
➤ YN0000: Failed with errors in 13s 606ms</pre>
