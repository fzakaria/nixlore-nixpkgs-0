From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.133.0 -> 1.135.0
Date: Sun, 30 Aug 2026 04:17:03 +0000
Message-ID: <556867.c5466655182@nixpkgs.nixlore.dev>
In-Reply-To: <556867@nixpkgs.nixlore.dev>
References: <556867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556867#issuecomment-5466655182
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · bc82371f995906091bd61a05d6b67d0c1364d040 → a75bb1fd82fe3d02b62a3739516396126c344291

Expand this for a reproducible command.
```sh
npb --base bc82371f995906091bd61a05d6b67d0c1364d040 --head 8b1fd75a8c71902cb97e11f96d68da6a3d6e7642 --patch 8b1fd75a8c71902cb97e11f96d68da6a3d6e76n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages (1 unique)
- `vscodium.tests` = `devin-desktop.tests.xorg`

✅ → ✅ · 12 packages
- `antigravity-ide-fhs`
- `antigravity-ide`
- `code-cursor-fhs`
- `code-cursor`
- `devin-desktop`
- `kiro-fhs`
- `kiro`
- `vscode-fhs`
- `vscode-with-extensions`
- `vscode`
- `vscodium-fhs`
- `vscodium`

### `aarch64-linux`

✅ → 🚫 · 3 packages
- `vscode-fhs`
- `vscode-with-extensions`
- `vscode`

❌ → ❌ · 1 package
- `vscodium.tests`

✅ → ✅ · 6 packages
- `antigravity-ide-fhs`
- `antigravity-ide`
- `code-cursor-fhs`
- `code-cursor`
- `vscodium-fhs`
- `vscodium`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `vscode-with-extensions`
- `vscode`
