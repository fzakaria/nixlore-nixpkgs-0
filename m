From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] google-chrome: 158.0.8127.107 -> 159.0.8154.58
Date: Tue, 08 Dec 2026 23:09:12 +0000
Message-ID: <599618.c7534207724@nixpkgs.nixlore.dev>
In-Reply-To: <599618@nixpkgs.nixlore.dev>
References: <599618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599618#issuecomment-7534207724
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 7d2ef316a3f72a8e10edd1115e9341b35f8bc117 → edb3fa4187b5d76b13879721099a09fe1a394200
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 7d2ef316a3f72a8e10edd1115e9341b35f8bc117 --head 7d2ef316a3f72a8e10edd1115e9341b35f8bc117 --patch 7d2ef316a3f72a8e10edd1115e9341b35f8bc117...edb3fa4187b5d76b13879721099a09fe1a394200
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
- `google-chrome.tests.nixos`
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `google-chrome.tests.nixos`
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`
