From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] navidrome: 0.59 -> 0.60
Date: Sun, 08 Feb 2026 11:01:46 +0000
Message-ID: <487999.c3867004328@nixpkgs.nixlore.dev>
In-Reply-To: <487999@nixpkgs.nixlore.dev>
References: <487999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487999#issuecomment-3867004328
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487999`
Commit: `bb7cd4f9ac088afc22b3cffc043e44cebb03e9ab`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- navidrome

---

Error logs: `x86_64-linux`

navidrome
<pre>- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 6.68s

PWA v1.2.0
Building src/sw.js service worker (&quot;es&quot; format)...
vite v7.3.1 building client environment for production...
✓ 1 modules transformed.
build/sw.mjs  0.87 kB │ gzip: 0.46 kB │ map: 2.59 kB
✓ built in 7ms

PWA v1.2.0
mode      injectManifest
format:   es
precache  14 entries (2529.95 KiB)
files generated
  build/sw.js
  build/sw.js.map
Building subPackage .
github.com/navidrome/navidrome/adapters/taglib: invalid flag in pkg-config --cflags: --define-prefix</pre>
