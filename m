From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.detect-secrets: disable tests for optional dependencies
Date: Fri, 24 Jul 2026 11:32:06 +0000
Message-ID: <544215.c5069365054@nixpkgs.nixlore.dev>
In-Reply-To: <544215@nixpkgs.nixlore.dev>
References: <544215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544215#issuecomment-5069365054
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · e69d9ac3cae5047d68d72043916cd81a1c091a07 → 340d0ca38ef4ab35fbcb4b4974b4ec24bcfd36fe

Expand this for a reproducible command.
```sh
npb --base e69d9ac3cae5047d68d72043916cd81a1c091a07 --head a2ba1adc5708b786a8596ed11c47ab851a0bd25f --patch a2ba1adc5708b786a8596ed11c47ab851a0bd25f...340d0ca38ef4ab35fbcb4b4974b4ec24bcfd36fe -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `detect-secrets`
- `prowler`
- `python313Packages.detect-secrets`
- `python314Packages.detect-secrets`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `detect-secrets`
- `prowler`
- `python313Packages.detect-secrets`
- `python314Packages.detect-secrets`

### `aarch64-darwin`

✅ → ✅ · 4 packages
- `detect-secrets`
- `prowler`
- `python313Packages.detect-secrets`
- `python314Packages.detect-secrets`
