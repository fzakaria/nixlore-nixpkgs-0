From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataclass-wizard: 0.39.1 -> 1.0.0
Date: Sat, 12 Sep 2026 16:05:36 +0000
Message-ID: <538110.c5647035135@nixpkgs.nixlore.dev>
In-Reply-To: <538110@nixpkgs.nixlore.dev>
References: <538110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538110#issuecomment-5647035135
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 99ba0398ef102b46e23b50a5c5c1f80acaaecc6f → c79b92db542b3ffe45887175882910ca38b7026f

Expand this for a reproducible command.
```sh
npb --base 99ba0398ef102b46e23b50a5c5c1f80acaaecc6f --head 8c57830ed95cb0104d50f1ef9a103c67a4144ccf --patch 8c57830ed95cb0104d50f1ef9a103c67a4144ccf...c79b92db542b3ffe45887175882910ca38b7026f -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 4 packages
- `python313Packages.todoist-api-python`
- `python313Packages.yardstick`
- `python314Packages.todoist-api-python`
- `python314Packages.yardstick`

✅ → 🚫 · 2 packages
- `tests.home-assistant-components.todoist`
- `vunnel`

✅ → ✅ · 5 packages
- `dataclass-wizard`
- `python313Packages.dataclass-wizard`
- `python313Packages.presenterm-export`
- `python314Packages.dataclass-wizard`
- `python314Packages.presenterm-export`

### `aarch64-linux`

✅ → ❌ · 4 packages
- `python313Packages.todoist-api-python`
- `python313Packages.yardstick`
- `python314Packages.todoist-api-python`
- `python314Packages.yardstick`

✅ → 🚫 · 2 packages
- `tests.home-assistant-components.todoist`
- `vunnel`

✅ → ✅ · 5 packages
- `dataclass-wizard`
- `python313Packages.dataclass-wizard`
- `python313Packages.presenterm-export`
- `python314Packages.dataclass-wizard`
- `python314Packages.presenterm-export`

### `aarch64-darwin`

✅ → ❌ · 4 packages
- `python313Packages.todoist-api-python`
- `python313Packages.yardstick`
- `python314Packages.todoist-api-python`
- `python314Packages.yardstick`

✅ → 🚫 · 1 package
- `vunnel`

✅ → ✅ · 5 packages
- `dataclass-wizard`
- `python313Packages.dataclass-wizard`
- `python313Packages.presenterm-export`
- `python314Packages.dataclass-wizard`
- `python314Packages.presenterm-export`
