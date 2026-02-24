From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Tue, 24 Feb 2026 09:55:31 +0000
Message-ID: <488091.c3950459325@nixpkgs.nixlore.dev>
In-Reply-To: <488091@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#issuecomment-3950459325
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488091`
Commit: `9f116f63c044032c3f9b72563eb5dee8a1098f44`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- navidrome

---

Error logs: `x86_64-linux`

navidrome
<pre>- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 6.67s

PWA v1.2.0
Building src/sw.js service worker (&quot;es&quot; format)...
vite v7.3.1 building client environment for production...
✓ 1 modules transformed.
build/sw.mjs  0.87 kB │ gzip: 0.46 kB │ map: 2.59 kB
✓ built in 7ms

PWA v1.2.0
mode      injectManifest
format:   es
precache  14 entries (2530.14 KiB)
files generated
  build/sw.js
  build/sw.js.map
Building subPackage .
github.com/navidrome/navidrome/adapters/taglib: invalid flag in pkg-config --cflags: --define-prefix</pre>
