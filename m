From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Tue, 13 Oct 2026 22:32:09 +0000
Message-ID: <569770.c6156621511@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6156621511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569770`
Commit: `adc8a1958aefe1a9aae77fe267bad42a2f1058dc`

---
### `x86_64-linux`

  ✅ 2 packages built:

- opencode2
- opencode-desktop2

---
### `aarch64-linux`

  ✅ 2 packages built:

- opencode2
- opencode-desktop2

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- opencode2
- opencode-desktop2

---

opencode2
<pre>precache  1618 entries (35032.28 KiB)
files generated
  dist/sw.js
[PLUGIN_TIMINGS] Your build spent 100% of 4.1s inside plugin hooks (4.3s).
Measured inside the callback, so queue time is excluded and time the callback itself awaited is not:
  - solid transform (36%, 1.5s, 5982 calls)
  - vite:worker load (34%, 1.4s, 1 call)
  - vite-plugin-pwa:build closeBundle (25%, 1.0s, 1 call)
Those rows are 94% of the build; the rest of the 100% is below.
Not measurable — 4 hooks whose calls overlap, so elapsed time covers work other calls were doing. Profile with `node --cpu-prof`:
  - vite:asset load (71 calls)
  - @tailwindcss/vite:generate:build transform (61 calls)
  - vite:worker-import-meta-url transform (4 calls)
  … and 1 more
See https://rolldown.rs/reference/InputOptions.checks#plugintimings for more details.

building cli-darwin-arm64
buildPhase completed in 40 seconds
Running phase: installPhase
/nix/store/iv6ys762092i31xwsa07mw40hbp4vba5-stdenv-darwin/setup: line 1785: --set: command not found</pre>
