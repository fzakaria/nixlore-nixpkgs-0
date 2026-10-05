From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix build warnings
Date: Mon, 05 Oct 2026 00:21:26 +0000
Message-ID: <568773.c5986000622@nixpkgs.nixlore.dev>
In-Reply-To: <568773@nixpkgs.nixlore.dev>
References: <568773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568773#issuecomment-5986000622
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 41a5f2d024c835b961344e9251113613492170cf → f6d284448c9029c0197e79cdf65f31398a0d7995

Expand this for a reproducible command.
```sh
npb --base 41a5f2d024c835b961344e9251113613492170cf --head 8f534402633d8830fe4f50319964e43847b474ad --patch 8f534402633d8830fe4f50319964e43847b474ad...f6d284448c9029c0197e79cdf65f31398a0d7995 -s x86_64-linux -s aarch64-linux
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
- `photoview`

✅ → ✅ · 4 packages
- `darktable`
- `photoprism.tests.photoprism`
- `photoprism.tests.version`
- `photoprism`

### `aarch64-linux`

❌ → ❌ · 1 package
- `photoview`

✅ → ✅ · 4 packages
- `darktable`
- `photoprism.tests.photoprism`
- `photoprism.tests.version`
- `photoprism`
