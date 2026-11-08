From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dragonfly: rename to dragonfly2
Date: Sun, 08 Nov 2026 15:21:45 +0000
Message-ID: <584623.c6723283745@nixpkgs.nixlore.dev>
In-Reply-To: <584623@nixpkgs.nixlore.dev>
References: <584623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584623#issuecomment-6723283745
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · ed0301bb23158f6693450944e43f31e9297afbc8 → 16b1eed9458046b620ee32c1f4c9f27b22cb2f00
```sh
npb -s aarch64-linux -s aarch64-darwin --base ed0301bb23158f6693450944e43f31e9297afbc8 --head 5a551bbbc1a8e98d7afefcdc221264b7afc0cdb7 --patch 5a551bbbc1a8e98d7afefcdc221264b7afc0cdb7...16b1eed9458046b620ee32c1f4c9f27b22cb2f00
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

➖ → ✅ · 2 packages
- `python313Packages.dragonfly2`
- `python314Packages.dragonfly2`

❌ → ➖ · 2 packages
- `python313Packages.dragonfly`
- `python314Packages.dragonfly`

### `aarch64-darwin`

➖ → ⏩ · 2 packages (1 unique)
- `python313Packages.dragonfly2` = `python314Packages.dragonfly2`

⏩ → ➖ · 2 packages (1 unique)
- `python313Packages.dragonfly` = `python314Packages.dragonfly`
