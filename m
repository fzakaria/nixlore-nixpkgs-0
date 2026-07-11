From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: 0.9.0 -> 0.9.1
Date: Sat, 11 Jul 2026 11:36:21 +0000
Message-ID: <540425.c4945328365@nixpkgs.nixlore.dev>
In-Reply-To: <540425@nixpkgs.nixlore.dev>
References: <540425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540425#issuecomment-4945328365
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540425`
Commit: `78120fb26ad712d00c5556ce81bd0cea565933eb`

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
✓ 2186 modules transformed.
dist/index.html                     0.48 kB │ gzip:   0.30 kB
dist/src/overlay/index.html         0.71 kB │ gzip:   0.36 kB
dist/assets/overlay-DXiR4Jjz.css    5.76 kB │ gzip:   1.82 kB
dist/assets/main-Bvc5_SS0.css      49.53 kB │ gzip:   8.73 kB
dist/assets/overlay-BXwIOinr.js     3.62 kB │ gzip:   1.52 kB
dist/assets/main-DZ9D9Lcc.js      512.63 kB │ gzip: 160.73 kB
dist/assets/index-D9FNrudK.js     745.73 kB │ gzip: 203.49 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 38.13s
cargo-tauri.hook cargoFlags: -j 12 --target aarch64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target aarch64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>
