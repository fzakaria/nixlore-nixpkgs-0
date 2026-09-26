From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: 4.20.2 -> 4.20.3
Date: Sat, 26 Sep 2026 02:42:30 +0000
Message-ID: <566293.c5842462583@nixpkgs.nixlore.dev>
In-Reply-To: <566293@nixpkgs.nixlore.dev>
References: <566293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566293#issuecomment-5842462583
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f76546e35876d9bf41424c2d4805db7efd5a6c47 → 464f1c00e9b3d2fa4c1f36c32a832ee459da53e6

Expand this for a reproducible command.
```sh
npb --base f76546e35876d9bf41424c2d4805db7efd5a6c47 --head 464f1c00e9b3d2fa4c1f36c32a832ee459da53e6 -p shadow -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `shadow.tests.shadow.login`
- `shadow.tests.shadow.system`
- `shadow`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `shadow.tests.shadow.login`
- `shadow.tests.shadow.system`
- `shadow`

### `aarch64-darwin`

⏩ → ⏩ · 1 package
- `shadow`
