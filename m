From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: fix build of z3-4.8.5 after setuptool update
Date: Sun, 26 Jul 2026 11:56:50 +0000
Message-ID: <545244.c5083361064@nixpkgs.nixlore.dev>
In-Reply-To: <545244@nixpkgs.nixlore.dev>
References: <545244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545244#issuecomment-5083361064
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 393884397a3a7e75200e984cb95ebe3d5203b93b → 210237e80bd3d8eb6936d17747dfdb681ace1448

Expand this for a reproducible command.
```sh
npb --base 393884397a3a7e75200e984cb95ebe3d5203b93b --head 0712e4c80cdcc659097dbca239d9ea2dca1f2273 --patch 0712e4c80cdcc659097dbca239d9ea2dca1f2273...210237e80bd3d8eb6936d17747dfdb681ace1448 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 1 package
- `fstar`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `fstar`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `fstar`
