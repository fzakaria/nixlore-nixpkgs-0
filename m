From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handy: 0.8.3 -> 0.9.0; add faukah to maintainers
Date: Thu, 02 Jul 2026 10:07:14 +0000
Message-ID: <537725.c4864548111@nixpkgs.nixlore.dev>
In-Reply-To: <537725@nixpkgs.nixlore.dev>
References: <537725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537725#issuecomment-4864548111
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537725`
Commit: `8c37e11a0bbb8569f77791ec7188f79777be06db`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- handy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- handy

---

handy
<pre>$ tsc &amp;&amp; vite build
vite v6.4.1 building for production...
✓ 2182 modules transformed.
dist/index.html                     0.48 kB │ gzip:   0.29 kB
dist/src/overlay/index.html         0.71 kB │ gzip:   0.36 kB
dist/assets/overlay-BiGCQp5E.css    5.33 kB │ gzip:   1.76 kB
dist/assets/main-BxeTvmpC.css      48.69 kB │ gzip:   8.63 kB
dist/assets/overlay-Dwxxg-Nz.js     3.62 kB │ gzip:   1.52 kB
dist/assets/main-BB4g1u7C.js      511.22 kB │ gzip: 160.24 kB
dist/assets/index-D-toIovZ.js     672.31 kB │ gzip: 185.65 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 37.85s
cargo-tauri.hook cargoFlags: -j 12 --target aarch64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target aarch64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>
