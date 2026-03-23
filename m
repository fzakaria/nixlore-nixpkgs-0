From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitejs: 7.3.1 -> 8.0.0
Date: Mon, 23 Mar 2026 17:31:14 +0000
Message-ID: <500572.c4112411021@nixpkgs.nixlore.dev>
In-Reply-To: <500572@nixpkgs.nixlore.dev>
References: <500572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500572#issuecomment-4112411021
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500572`
Commit: [`4aaac3247a31d4982520dc9f3994e82e0bc6d87d`](https://github.com/NixOS/nixpkgs/commit/4aaac3247a31d4982520dc9f3994e82e0bc6d87d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4aaac3247a31d4982520dc9f3994e82e0bc6d87d..pull/500572/head))
Merge: [`255f5135830d75f5fceff9691d16c7e637268179`](https://github.com/NixOS/nixpkgs/commit/255f5135830d75f5fceff9691d16c7e637268179)

Logs: https://github.com/Knuspii/nixpkgs-review-gha/actions/runs/23449513320

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vitejs

---

Error logs: `x86_64-linux`

vitejs
<pre>searching for dependencies of /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/sass-embedded-linux-x64@1.97.3/node_modules/sass-embedded-linux-x64/dart-sass/src/sass.snapshot
searching for dependencies of /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@parcel+watcher-linux-x64-glibc@2.5.6/node_modules/@parcel/watcher-linux-x64-glibc/watcher.node
    libstdc++.so.6 -&gt; not found!
    libgcc_s.so.1 -&gt; not found!
skipping /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@esbuild+linux-x64@0.27.3/node_modules/@esbuild/linux-x64/bin/esbuild because it is statically linked
searching for dependencies of /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rollup+rollup-linux-x64-gnu@4.59.0/node_modules/@rollup/rollup-linux-x64-gnu/rollup.linux-x64-gnu.node
    libgcc_s.so.1 -&gt; not found!
searching for dependencies of /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rolldown+binding-linux-x64-gnu@1.0.0-rc.9/node_modules/@rolldown/binding-linux-x64-gnu/rolldown-binding.linux-x64-gnu.node
    libgcc_s.so.1 -&gt; not found!
searching for dependencies of /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/lightningcss-linux-x64-gnu@1.32.0/node_modules/lightningcss-linux-x64-gnu/lightningcss.linux-x64-gnu.node
    libgcc_s.so.1 -&gt; not found!
auto-patchelf: 6 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@unrs+resolver-binding-linux-x64-gnu@1.11.1/node_modules/@unrs/resolver-binding-linux-x64-gnu/resolver.linux-x64-gnu.node
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@parcel+watcher-linux-x64-glibc@2.5.6/node_modules/@parcel/watcher-linux-x64-glibc/watcher.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@parcel+watcher-linux-x64-glibc@2.5.6/node_modules/@parcel/watcher-linux-x64-glibc/watcher.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rollup+rollup-linux-x64-gnu@4.59.0/node_modules/@rollup/rollup-linux-x64-gnu/rollup.linux-x64-gnu.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rolldown+binding-linux-x64-gnu@1.0.0-rc.9/node_modules/@rolldown/binding-linux-x64-gnu/rolldown-binding.linux-x64-gnu.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/ld35padl2ax1zcgs2nyp4k81b31j6jgy-vitejs-8.0.0/lib/vite/node_modules/.pnpm/lightningcss-linux-x64-gnu@1.32.0/node_modules/lightningcss-linux-x64-gnu/lightningcss.linux-x64-gnu.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vitejs

---

Error logs: `aarch64-linux`

vitejs
<pre>searching for dependencies of /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/sass-embedded-linux-arm64@1.97.3/node_modules/sass-embedded-linux-arm64/dart-sass/src/sass.snapshot
searching for dependencies of /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@parcel+watcher-linux-arm64-glibc@2.5.6/node_modules/@parcel/watcher-linux-arm64-glibc/watcher.node
    libstdc++.so.6 -&gt; not found!
    libgcc_s.so.1 -&gt; not found!
skipping /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@esbuild+linux-arm64@0.27.3/node_modules/@esbuild/linux-arm64/bin/esbuild because it is statically linked
searching for dependencies of /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rollup+rollup-linux-arm64-gnu@4.59.0/node_modules/@rollup/rollup-linux-arm64-gnu/rollup.linux-arm64-gnu.node
    libgcc_s.so.1 -&gt; not found!
searching for dependencies of /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rolldown+binding-linux-arm64-gnu@1.0.0-rc.9/node_modules/@rolldown/binding-linux-arm64-gnu/rolldown-binding.linux-arm64-gnu.node
    libgcc_s.so.1 -&gt; not found!
searching for dependencies of /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/lightningcss-linux-arm64-gnu@1.32.0/node_modules/lightningcss-linux-arm64-gnu/lightningcss.linux-arm64-gnu.node
    libgcc_s.so.1 -&gt; not found!
auto-patchelf: 6 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@unrs+resolver-binding-linux-arm64-gnu@1.11.1/node_modules/@unrs/resolver-binding-linux-arm64-gnu/resolver.linux-arm64-gnu.node
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@parcel+watcher-linux-arm64-glibc@2.5.6/node_modules/@parcel/watcher-linux-arm64-glibc/watcher.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@parcel+watcher-linux-arm64-glibc@2.5.6/node_modules/@parcel/watcher-linux-arm64-glibc/watcher.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rollup+rollup-linux-arm64-gnu@4.59.0/node_modules/@rollup/rollup-linux-arm64-gnu/rollup.linux-arm64-gnu.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/@rolldown+binding-linux-arm64-gnu@1.0.0-rc.9/node_modules/@rolldown/binding-linux-arm64-gnu/rolldown-binding.linux-arm64-gnu.node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/rzj5m67yx1n3vv9qqwc2f1dbxi8ab3mp-vitejs-8.0.0/lib/vite/node_modules/.pnpm/lightningcss-linux-arm64-gnu@1.32.0/node_modules/lightningcss-linux-arm64-gnu/lightningcss.linux-arm64-gnu.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vitejs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vitejs
