From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rucio: un-pin from python 3.12
Date: Mon, 07 Sep 2026 04:22:59 +0000
Message-ID: <557492.c5564992320@nixpkgs.nixlore.dev>
In-Reply-To: <557492@nixpkgs.nixlore.dev>
References: <557492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557492#issuecomment-5564992320
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 9923958d5dfbb650ec7c489dac14f02555312671 → f03ef86703d26d22ac8c01fe7bda09f5ebfde0c6

Expand this for a reproducible command.
```sh
npb --base 9923958d5dfbb650ec7c489dac14f02555312671 --head 9cf6da1cb2e226c2d5b51edc6c5c3843e54c92c1 --patch 9cf6da1cb2e226c2d5b51edc6c5c3843e54c92c1...f03ef86703d26d22ac8c01fe7bda09f5ebfde0c6 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `rucio`

⏩ → ✅ · 2 packages
- `python313Packages.rucio`
- `python314Packages.rucio`

### `aarch64-linux`

✅ → ✅ · 1 package
- `rucio`

⏩ → ✅ · 2 packages
- `python313Packages.rucio`
- `python314Packages.rucio`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `rucio`

⏩ → ✅ · 2 packages
- `python313Packages.rucio`
- `python314Packages.rucio`
