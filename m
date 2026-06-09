From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piped: use pnpm 10
Date: Tue, 09 Jun 2026 15:00:04 +0000
Message-ID: <529330.c4661082870@nixpkgs.nixlore.dev>
In-Reply-To: <529330@nixpkgs.nixlore.dev>
References: <529330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529330#issuecomment-4661082870
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529330`
Commit: `43af989f50e5b854bc157c0fb3e179b51fc8675e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- piped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- piped

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- piped

---

piped
<pre>
PWA v0.20.5
mode      generateSW
precache  48 entries (1408.69 KiB)
files generated
  dist/sw.js.map
  dist/sw.js
  dist/workbox-4dbe5713.js.map
  dist/workbox-4dbe5713.js
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
/nix/store/32ci8m3y91ffnkbmy910cpmiwh8127vh-npm-build-hook/nix-support/setup-hook: line 3:  7823 Abort trap: 6              npm run ${npmWorkspace+--workspace=$npmWorkspace} &quot;$npmBuildScript&quot; $npmBuildFlags &quot;${npmBuildFlagsArray[@]}&quot; $npmFlags &quot;${npmFlagsArray[@]}&quot;

ERROR: `npm run build [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>
