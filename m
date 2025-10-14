From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.correctionlib: reduce churn on compiler updates
Date: Tue, 14 Oct 2025 04:06:20 +0000
Message-ID: <451855.c3400029298@nixpkgs.nixlore.dev>
In-Reply-To: <451855@nixpkgs.nixlore.dev>
References: <451855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451855#issuecomment-3400029298
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451855`
Commit: `9c56f0f314c16849f438cd76bb3870df280f0450`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist

---

### Notes

`python3Packages.coffea` depends on `python3Packages.dask-awkward` which is known to be broken (and not immediately repairable due to issues within the dask project itself).
