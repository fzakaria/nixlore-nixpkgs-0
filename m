From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 6.4.4 -> 6.5.3
Date: Sat, 29 Aug 2026 13:16:40 +0000
Message-ID: <557675.c5462627538@nixpkgs.nixlore.dev>
In-Reply-To: <557675@nixpkgs.nixlore.dev>
References: <557675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557675#issuecomment-5462627538
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · e9dd8ec2ac2fa931416d8d3f43ab29905fc65bd9 → 6888b41b3a9cc4a6ceba638616fa0184d4857288

Expand this for a reproducible command.
```sh
npb --base e9dd8ec2ac2fa931416d8d3f43ab29905fc65bd9 --head e9f0b1d85361b3f44a080d721690b465e3dbc5a4 --patch e9f0b1d85361b3f44a080d721690b465e3dbc5a4...6888b41b3a9cc4a6ceba638616fa0184d4857288 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `xpraWithNvenc`

✅ → ✅ · 2 packages
- `x11docker`
- `xpra`

### `aarch64-linux`

❌ → ❌ · 1 package
- `xpraWithNvenc`

✅ → ✅ · 2 packages
- `x11docker`
- `xpra`

### `aarch64-darwin`

No changes.
