From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: 8.89.0 -> 9.3.0
Date: Tue, 14 Jul 2026 00:11:35 +0000
Message-ID: <541308.c4964086837@nixpkgs.nixlore.dev>
In-Reply-To: <541308@nixpkgs.nixlore.dev>
References: <541308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541308#issuecomment-4964086837
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541308`
Commit: `10ed643952dc472cf34e2e379c59b804196ce9b7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gitlab-duo

---

Error logs: `x86_64-linux`

gitlab-duo
<pre>==== CLI compilation (all targets) ====
[WARN ] 2026-07-14T00:08:28Z [summary] sourcemap upload (skipped) — SENTRY_TRACKING_ENABLED != true
[INFO ] 2026-07-14T00:08:28Z Creating empty directory: ./bin
[INFO ] 2026-07-14T00:08:28Z Building for target: bun-linux-x64-baseline
[INFO ] 2026-07-14T00:08:28Z $ bun build → ./bin/duo-linux-x64
 [130ms]  minify  -13.27 MB (estimate)
 [150ms]  bundle  3608 modules
Failed to download &#x27;bun-linux-x64-baseline-v1.3.13&#x27;: ConnectionRefused
[ERROR] 2026-07-14T00:08:28Z (exit nonzero, 1s) bun build → ./bin/duo-linux-x64
[ERROR] 2026-07-14T00:08:28Z [summary] bun-linux-x64-baseline — build failed

===== duo CLI compile 9.3.0 — summary =====
  STATUS   STEP                                      DETAIL
  ------   ----                                      ------
  SKIP     sourcemap upload                          SENTRY_TRACKING_ENABLED != true
  FAIL     bun-linux-x64-baseline                    build failed

Result: FAILURE — one or more steps failed

error: script &quot;build:binary&quot; exited with code 1</pre>
