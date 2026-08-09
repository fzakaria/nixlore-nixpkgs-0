From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfscrape: migrate to pyproject
Date: Sun, 09 Aug 2026 18:34:15 +0000
Message-ID: <527330.r4892197893@nixpkgs.nixlore.dev>
In-Reply-To: <527330@nixpkgs.nixlore.dev>
References: <527330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527330#pullrequestreview-4892197893
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This no longer seems to build...

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · be76e9286d140f31ec1727bdc7414c8a25be1852 → f7b5adfcff1c

Expand this for a reproducible command.
```sh
npb --base be76e9286d140f31ec1727bdc7414c8a25be1852 --head 05e0b0171b825c8f4ba558bb6b61fd2319a612cf --patch 05e0b0171b825c8f4ba558bb6b61fd2319a612n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 2 packages
- `python313Packages.cfscrape`
- `python314Packages.cfscrape`

✅ → ✅ · 1 package
- `tests.config-nix-unit`

### `aarch64-linux`

✅ → ❌ · 2 packages
- `python313Packages.cfscrape`
- `python314Packages.cfscrape`

✅ → ✅ · 1 package
- `tests.config-nix-unit`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `tests.config-nix-unit`
