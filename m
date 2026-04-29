From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 18:07:50 +0000
Message-ID: <513745.c4346287678@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4346287678
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## ⚠️  **gitbeaker-cli doesn't build on `aarch64-linux` and `x86_64-darwin` on latest unstable: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25079844025**

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p gitbeaker-cli -p insulator2 -p learn6502 -p outline -p peacock -p mastodon -p linkwarden -p cockpit-zfs`
Commit: [`787490f0408fa31fd7ffd79bec6b8b1cc489d6d5`](https://github.com/NixOS/nixpkgs/commit/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5..pull/513745/head))
Merge: [`a3dbbd779dbdd453bd6433f917aae186584b7c98`](https://github.com/NixOS/nixpkgs/commit/a3dbbd779dbdd453bd6433f917aae186584b7c98)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/f09bc1wl76x3k8q0wc9j1b6g0n61fj99-cockpit-zfs-1.2.12-2 \
  /nix/store/0p94vhgalmnqv83jk5gy4ccri69vxng6-gitbeaker-cli-43.8.0 \
  /nix/store/2pls9cakj9rifhdq2f21lxsm824a60y1-insulator2-2.14.0 \
  /nix/store/b3czshhvb1l7zsbc6rjha23rimdapdaq-learn6502-0.6.3 \
  /nix/store/vpvhsvi78cgriiz10jzpc4dcr6zb3pz4-linkwarden-2.14.0 \
  /nix/store/pnjjj1kp5ah0vwx0dgjxxwzk1s5npccp-mastodon-4.5.9 \
  /nix/store/mrfs9g8s3nkpj7shwv71hwzw8mnqqpvk-outline-1.7.0 \
  /nix/store/9ijzhc9f7hg5wn9pl9fjvx9n3m4xidr9-peacock-8.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/nlj6k4bnmh6mhx8v0fm18dsl5wfd57dw-cockpit-zfs-1.2.12-2 \
  /nix/store/ipws4hcf0by0hmx4845xgy72bxl81i6y-insulator2-2.14.0 \
  /nix/store/bk89qj7b3fxmbkvn17j91hfzk5sj64jj-learn6502-0.6.3 \
  /nix/store/dlr1wpqhrzz1w45ccq7y8c9gyr55ys53-mastodon-4.5.9 \
  /nix/store/nncrmmnz3bjpf4kpf192691w1pp1px8z-outline-1.7.0 \
  /nix/store/r72wmb8a57y6rnq4mf7q5vblpf33igb8-peacock-8.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/4pj7n7hadmd158i7b4vzym26plyikxns-gitbeaker-cli-43.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- cockpit-zfs
- gitbeaker-cli
- insulator2
- learn6502
- linkwarden
- mastodon
- outline
- peacock

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gitbeaker-cli

  :white_check_mark: 6 packages built:

- cockpit-zfs
- insulator2
- learn6502
- mastodon
- outline
- peacock

---

Error logs: `aarch64-linux`

gitbeaker-cli
<pre>node_modules/update-browserslist-db/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/amh21igq2gjg6ai42f3ksan8fh89qvpm-nodejs-24.14.1/bin/node&quot;
➤ YN0000: · Yarn 4.14.1
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 417ms
➤ YN0000: ┌ Post-resolution validation
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN00028;;: │ gitbeaker@workspace:. doesn&#x27;t provide @types/node (pdc5e7c), requested by @auto-it/core.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN00868;;: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements &lt;hash&gt; for details, where &lt;hash&gt; is the six-letter p-prefixed code.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN00868;;: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 0s 670ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ @swc/core@npm:1.13.20 [2fdf4] must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ nx@npm:20.8.2 [29cdd] must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ unrs-resolver@npm:1.11.1 must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ esbuild@npm:0.25.10 must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0009---build_failedYN00098;;: │ @swc/core@npm:1.13.20 [2fdf4] couldn&#x27;t be built successfully (exit code 129, logs can be found here: /build/xfs-79ea799b/build.log)
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ nx@npm:21.6.3 [2fdf4] must be built because it never has been before or the last one failed
➤ YN0000: └ Completed in 5s 728ms
➤ YN0000: · Failed with errors in 7s 71ms</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gitbeaker-cli

---

Error logs: `x86_64-darwin`

gitbeaker-cli
<pre>node_modules/tree-kill/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/w9axwcpzxv1cd78d6v748az2j08k6vfw-nodejs-24.14.1/bin/node&quot;
➤ YN0000: · Yarn 4.14.1
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 695ms
➤ YN0000: ┌ Post-resolution validation
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN00028;;: │ gitbeaker@workspace:. doesn&#x27;t provide @types/node (pdc5e7c), requested by @auto-it/core.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN00868;;: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements &lt;hash&gt; for details, where &lt;hash&gt; is the six-letter p-prefixed code.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN00868;;: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 1s 418ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ @swc/core@npm:1.13.20 [2fdf4] must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ nx@npm:20.8.2 [29cdd] must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ unrs-resolver@npm:1.11.1 must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ esbuild@npm:0.25.10 must be built because it never has been before or the last one failed
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0009---build_failedYN00098;;: │ @swc/core@npm:1.13.20 [2fdf4] couldn&#x27;t be built successfully (exit code 129, logs can be found here: /nix/build/nix-5118-2529146965/xfs-6eab1100/build.log)
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ nx@npm:21.6.3 [2fdf4] must be built because it never has been before or the last one failed
➤ YN0000: └ Completed in 11s 492ms
➤ YN0000: · Failed with errors in 13s 947ms</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitbeaker-cli
