From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 155.0.8059.39 -> 155.0.8059.79
Date: Tue, 13 Oct 2026 21:56:09 +0000
Message-ID: <573786.c6156033639@nixpkgs.nixlore.dev>
In-Reply-To: <573786@nixpkgs.nixlore.dev>
References: <573786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573786#issuecomment-6156033639
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · a784d6335e1edac667a7758ace8c274ba9019a9f → ea03d393394d1a0df716539956830cfe8ef59d5e

Expand this for a reproducible command.
```sh
npb --base a784d6335e1edac667a7758ace8c274ba9019a9f --head a784d6335e1edac667a7758ace8c274ba9019a9f --patch a784d6335e1edac667a7758ace8c274ba9019a9f...ea03d393394d1a0df716539956830cfe8ef59d5e -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `x86_64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`
