From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: pin pnpm to v10
Date: Tue, 09 Jun 2026 13:44:09 +0000
Message-ID: <529495.c4660385208@nixpkgs.nixlore.dev>
In-Reply-To: <529495@nixpkgs.nixlore.dev>
References: <529495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529495#issuecomment-4660385208
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529495`
Commit: `e0e88f969ede16d718c7283982b408fc44b1f7a4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rquickshare

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rquickshare

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- rquickshare

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rquickshare

---

rquickshare
<pre>
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +487

Progress: resolved 1, reused 0, downloaded 0, added 0
Progress: resolved 487, reused 0, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/@tauri-apps/api/-/api-2.2.0.tgz.
Progress: resolved 487, reused 0, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.0&#x27;
</pre>

---

rquickshare
<pre>
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +487

Progress: resolved 1, reused 0, downloaded 0, added 0
Progress: resolved 487, reused 0, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/@tauri-apps/api/-/api-2.2.0.tgz.
Progress: resolved 487, reused 0, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.0&#x27;
</pre>

---

rquickshare
<pre>
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +486

Progress: resolved 1, reused 0, downloaded 0, added 0
Progress: resolved 486, reused 0, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/@vue/devtools-api/-/devtools-api-6.6.3.tgz.
Progress: resolved 486, reused 0, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.0&#x27;
</pre>

---

rquickshare
<pre>user-agent=pnpm/10.34.0 npm/? node/v24.15.0 darwin arm64

Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +486

Progress: resolved 1, reused 0, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/@tauri-apps/api/-/api-2.2.0.tgz.
Progress: resolved 1, reused 0, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.0&#x27;
</pre>
