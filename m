From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversionClient: fix `swig-4.4` build
Date: Wed, 08 Apr 2026 20:38:16 +0000
Message-ID: <507707.r4078099364@nixpkgs.nixlore.dev>
In-Reply-To: <507707@nixpkgs.nixlore.dev>
References: <507707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507707#pullrequestreview-4078099364
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks for the fix!

# `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507707 -p subversionClient`
Commit: [`6bef404954630b70426c6e7990f0fdc6fe79546f`](https://github.com/NixOS/nixpkgs/commit/6bef404954630b70426c6e7990f0fdc6fe79546f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bef404954630b70426c6e7990f0fdc6fe79546f..pull/507707/head))
Merge: [`357cd56e7a822c326db4a9ad1f4f6638d84100f1`](https://github.com/NixOS/nixpkgs/commit/357cd56e7a822c326db4a9ad1f4f6638d84100f1)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24156433790

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- subversionClient
- subversionClient.dev (subversionClient.dev.dev, subversionClient.dev.man)
- subversionClient.man (subversionClient.man.dev, subversionClient.man.man)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- subversionClient
- subversionClient.dev (subversionClient.dev.dev, subversionClient.dev.man)
- subversionClient.man (subversionClient.man.dev, subversionClient.man.man)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- subversionClient
- subversionClient.dev (subversionClient.dev.dev, subversionClient.dev.man)
- subversionClient.man (subversionClient.man.dev, subversionClient.man.man)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- subversionClient
- subversionClient.dev (subversionClient.dev.dev, subversionClient.dev.man)
- subversionClient.man (subversionClient.man.dev, subversionClient.man.man)

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
