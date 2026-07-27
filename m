From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parselmouth: fix pname
Date: Mon, 27 Jul 2026 12:40:48 +0000
Message-ID: <545730.c5091408356@nixpkgs.nixlore.dev>
In-Reply-To: <545730@nixpkgs.nixlore.dev>
References: <545730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545730#issuecomment-5091408356
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · ee5dd44a271e4e2cf0001c3320658707a30bd2f7 → 77456443e37184002c9d379559253c6ca322fe50

Expand this for a reproducible command.
```sh
npb --base ee5dd44a271e4e2cf0001c3320658707a30bd2f7 --head 7b130a7b75349d5a7de37784cff9da88dab34ce3 --patch 7b130a7b75349d5a7de37784cff9da88dab34ce3...77456443e37184002c9d379559253c6ca322fe50 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 2 packages
- `python313Packages.praat-parselmouth`
- `python314Packages.praat-parselmouth`

❌ → ➖ · 2 packages
- `python313Packages.parselmouth`
- `python314Packages.parselmouth`

### `aarch64-linux`

➖ → ✅ · 2 packages
- `python313Packages.praat-parselmouth`
- `python314Packages.praat-parselmouth`

❌ → ➖ · 2 packages
- `python313Packages.parselmouth`
- `python314Packages.parselmouth`

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `python313Packages.praat-parselmouth`
- `python314Packages.praat-parselmouth`

❌ → ➖ · 2 packages
- `python313Packages.parselmouth`
- `python314Packages.parselmouth`
