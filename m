From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libopenshot: fix build with abseil 2026, update to 1.1.1
Date: Thu, 12 Nov 2026 02:44:25 +0000
Message-ID: <586749.c6812833577@nixpkgs.nixlore.dev>
In-Reply-To: <586749@nixpkgs.nixlore.dev>
References: <586749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586749#issuecomment-6812833577
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 9397dcb09c9598a33509fbc0cce699bd4e6c84d5 → 4f182bb891ace8ce679c627a7f80d93fa92267c8
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 9397dcb09c9598a33509fbc0cce699bd4e6c84d5 --head 85b94ee91d485f918b64a3a131d5d1ab1c19a2ff --patch 85b94ee91d485f918b64a3a131d5d1ab1c19a2ff...4f182bb891ace8ce679c627a7f80d93fa92267c8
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
- `libopenshot-audio`

🚫 → ✅ · 1 package
- `openshot-qt`

❌ → ✅ · 1 package
- `libopenshot`

### `aarch64-linux`

✅ → ✅ · 1 package
- `libopenshot-audio`

🚫 → ✅ · 1 package
- `openshot-qt`

❌ → ✅ · 1 package
- `libopenshot`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `libopenshot`

🚫 → 🚫 · 1 package
- `openshot-qt`

✅ → ✅ · 1 package
- `libopenshot-audio`
