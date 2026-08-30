From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] feishin: bump electron to v43, clean up
Date: Sun, 30 Aug 2026 03:53:58 +0000
Message-ID: <557060.c5466570352@nixpkgs.nixlore.dev>
In-Reply-To: <557060@nixpkgs.nixlore.dev>
References: <557060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557060#issuecomment-5466570352
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 5657f95aa914c0f5997a591d2c77e313a8a4864d → 5d46a1a6fbf9369c232739cd1d7bdac9759daaa7

Expand this for a reproducible command.
```sh
npb --base 5657f95aa914c0f5997a591d2c77e313a8a4864d --head 617e637db5c6f4265f9b49da8a593b2fd51b5396 --patch 617e637db5c6f4265f9b49da8a593b2fd51b5396...5d46a1a6fbf9369c232739cd1d7bdac9759daaa7 -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `feishin`

➖ → ✅ · 2 packages
- `feishin.tests.caddy`
- `feishin.tests.nginx`

### `aarch64-linux`

✅ → ✅ · 1 package
- `feishin`

➖ → ✅ · 2 packages
- `feishin.tests.caddy`
- `feishin.tests.nginx`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `feishin`

➖ → ❔ · 2 packages
- `feishin.tests.caddy`
- `feishin.tests.nginx`

### `x86_64-darwin`

✅ → ✅ · 1 package
- `feishin`

➖ → ❔ · 2 packages
- `feishin.tests.caddy`
- `feishin.tests.nginx`
