From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npb: use system sqlite and zstd
Date: Sun, 08 Nov 2026 00:59:52 +0000
Message-ID: <584771.r5815860898@nixpkgs.nixlore.dev>
In-Reply-To: <584771@nixpkgs.nixlore.dev>
References: <584771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584771#pullrequestreview-5815860898
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work just fine.
```sh
nix run nixpkgs/df1e7c8#npb -- -s x86_64-linux -s aarch64-linux -s aarch64-darwin --pr 584771
```
## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 865a91a8a9747d65c3162a8b0b693006b227f49d → df1e7c8788a3e1e18a928b68374085265f366e33

Expand this for a reproducible command.
```sh
npb --base 865a91a8a9747d65c3162a8b0b693006b227f49d --head 57e6e4f760944b1f4dee80ab446426a3120f10fb --patch 57e6e4f760944b1f4dee80ab446426a3120f10fb...df1e7c8788a3e1e18a928b68374085265f366e33 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 1 package
- `npb`

### `aarch64-linux`

❌ → ✅ · 1 package
- `npb`

### `aarch64-darwin`

❌ → ✅ · 1 package
- `npb`

Reviewed-by: samestep <samestep@users.noreply.github.com>
