From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: fix darwin build
Date: Sat, 31 Oct 2026 19:50:34 +0000
Message-ID: <581493.c6548328133@nixpkgs.nixlore.dev>
In-Reply-To: <581493@nixpkgs.nixlore.dev>
References: <581493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581493#issuecomment-6548328133
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · e48248909bcf9ad4ba3a23d983aad8006fd0e254 → 3d806e16c26571d352c0c302228b7197b725f50f

Expand this for a reproducible command.
```sh
npb --base e48248909bcf9ad4ba3a23d983aad8006fd0e254 --head 020b03c6e90f2c9d947c46eeecd36381bc243df6 --patch 020b03c6e90f2c9d947c46eeecd36381bc243df6...3d806e16c26571d352c0c302228b7197b725f50f -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

🚫 → ❌ · 1 package
- `synfigstudio`

🚫 → ✅ · 2 packages
- `hikounomizu`
- `shotcut`

❌ → ✅ · 5 packages (4 unique)
- `kdePackages.mlt` = `qt6Packages.mlt`
- `mlt`
- `python313Packages.mlt`
- `python314Packages.mlt`

Taking a look into the synfigstudio failure now.
