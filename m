From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {apkeep,rebuilderd,kafka-delta-ingest}: use system aws-lc and zstd
Date: Sun, 08 Nov 2026 15:28:47 +0000
Message-ID: <584919.c6723360341@nixpkgs.nixlore.dev>
In-Reply-To: <584919@nixpkgs.nixlore.dev>
References: <584919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584919#issuecomment-6723360341
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · c7f47c2daa641aab19b210a42163b730b124c111 → 2dbbda597d77bf4741199bc8233ebc2a34127b14
```sh
npb -s aarch64-linux -s aarch64-darwin --base c7f47c2daa641aab19b210a42163b730b124c111 --head e08970817d7468500e23f9ffe58435f4dc4034df --patch e08970817d7468500e23f9ffe58435f4dc4034df...2dbbda597d77bf4741199bc8233ebc2a34127b14
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

🚫 → ✅ · 1 package
- `rebuilderd.tests.rebuilderd`

❌ → ✅ · 3 packages
- `apkeep`
- `kafka-delta-ingest`
- `rebuilderd`

### `aarch64-darwin`

❌ → ✅ · 2 packages
- `apkeep`
- `rebuilderd`

🚫 → ❔ · 1 package
- `rebuilderd.tests.rebuilderd`
