From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: fix build with system libs
Date: Sun, 08 Nov 2026 00:50:22 +0000
Message-ID: <584295.c6715261075@nixpkgs.nixlore.dev>
In-Reply-To: <584295@nixpkgs.nixlore.dev>
References: <584295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584295#issuecomment-6715261075
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · d2507f2edaf5a4ba9909656aba343873a137f0c0 → 99eba594e17c04609898df579ae409f3aa748a35
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base d2507f2edaf5a4ba9909656aba343873a137f0c0 --head 3582ed49e8b68d3adaefc0a917121e9bf7d8b98e --patch 3582ed49e8b68d3adaefc0a917121e9bf7d8b98e...99eba594e17c04609898df579ae409f3aa748a35
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 1 package
- `arf`

🚫 → 🚫 · 1 package
- `arfWrapper`

🚫 → ✅ · 1 package
- `vscode-extensions.posit.air-vscode`

❌ → ✅ · 1 package
- `air-formatter`

### `aarch64-linux`

🚫 → ❌ · 1 package
- `arf`

🚫 → 🚫 · 1 package
- `arfWrapper`

🚫 → ✅ · 1 package
- `vscode-extensions.posit.air-vscode`

❌ → ✅ · 1 package
- `air-formatter`

### `aarch64-darwin`

🚫 → ❌ · 1 package
- `arf`

🚫 → 🚫 · 1 package
- `arfWrapper`

🚫 → ✅ · 1 package
- `vscode-extensions.posit.air-vscode`

❌ → ✅ · 1 package
- `air-formatter`
