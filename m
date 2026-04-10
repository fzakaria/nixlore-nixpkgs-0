From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] podman-desktop: 1.23.1 -> 1.26.2
Date: Fri, 10 Apr 2026 12:17:29 +0000
Message-ID: <508520.c4223679447@nixpkgs.nixlore.dev>
In-Reply-To: <508520@nixpkgs.nixlore.dev>
References: <508520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508520#issuecomment-4223679447
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508520`
Commit: `57d5bcdbe858f16d33a45a6342966a0344863282`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- podman-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- podman-desktop

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- podman-desktop

---

Error logs: `x86_64-linux`

podman-desktop
<pre>/build /build/source
/build/source
Installing dependencies
 ERR_PNPM_UNSUPPORTED_ENGINE  Unsupported environment (bad pnpm and/or Node.js version)

Your Node version is incompatible with &quot;/build/source&quot;.

Expected version: &gt;=24.0.0
Got: v22.22.2

This is happening because the package&#x27;s manifest has an engines.node field specified.
To fix this issue, install the required Node version.

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field
</pre>

---

Error logs: `aarch64-linux`

podman-desktop
<pre>/build /build/source
/build/source
Installing dependencies
 ERR_PNPM_UNSUPPORTED_ENGINE  Unsupported environment (bad pnpm and/or Node.js version)

Your Node version is incompatible with &quot;/build/source&quot;.

Expected version: &gt;=24.0.0
Got: v22.22.2

This is happening because the package&#x27;s manifest has an engines.node field specified.
To fix this issue, install the required Node version.

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field
</pre>

---

Error logs: `aarch64-darwin`

podman-desktop
<pre>/nix/var/nix/builds/nix-52944-33610327 /nix/var/nix/builds/nix-52944-33610327/source
/nix/var/nix/builds/nix-52944-33610327/source
Installing dependencies
 ERR_PNPM_UNSUPPORTED_ENGINE  Unsupported environment (bad pnpm and/or Node.js version)

Your Node version is incompatible with &quot;/nix/var/nix/builds/nix-52944-33610327/source&quot;.

Expected version: &gt;=24.0.0
Got: v22.22.2

This is happening because the package&#x27;s manifest has an engines.node field specified.
To fix this issue, install the required Node version.

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field
</pre>
