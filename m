From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: 0.9.1 -> 0.9.5
Date: Sat, 08 Aug 2026 09:15:44 +0000
Message-ID: <550429.c5225473402@nixpkgs.nixlore.dev>
In-Reply-To: <550429@nixpkgs.nixlore.dev>
References: <550429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550429#issuecomment-5225473402
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550429`
Commit: `de7dbf3ba0aa2fda31d426d440a841b232534723`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- handy
- tests.config-nix-unit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- handy

  :white_check_mark: 1 package built:

- tests.config-nix-unit

> [!NOTE]
> This works on native aarch64-linux, not using binfmt.

---

handy
<pre>$ tsc &amp;&amp; vite build
vite v6.4.1 building for production...
✓ 2106 modules transformed.
dist/index.html                     0.48 kB │ gzip:   0.29 kB
dist/src/overlay/index.html         0.71 kB │ gzip:   0.36 kB
dist/assets/overlay-BZkKeUmS.css    6.04 kB │ gzip:   1.89 kB
dist/assets/main-CgErMig9.css      51.14 kB │ gzip:   8.98 kB
dist/assets/overlay-xChoyrvO.js     3.64 kB │ gzip:   1.53 kB
dist/assets/main-BXZucStB.js      484.87 kB │ gzip: 152.67 kB
dist/assets/index-SMnIc9RE.js     893.20 kB │ gzip: 246.19 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 32.69s
cargo-tauri.hook cargoFlags: -j 12 --target aarch64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target aarch64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>
