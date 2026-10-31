From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] julia: use cacert bundle instead of vendored CA bundle
Date: Sat, 31 Oct 2026 23:23:42 +0000
Message-ID: <581515.c6550537779@nixpkgs.nixlore.dev>
In-Reply-To: <581515@nixpkgs.nixlore.dev>
References: <581515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581515#issuecomment-6550537779
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · b8033b8589d1cfa160f7acec25141566c5874370 → 3692f43cb668b5ba8ab323899deb7d114c3f0aca

Expand this for a reproducible command.
```sh
npb --base b8033b8589d1cfa160f7acec25141566c5874370 --head b8033b8589d1cfa160f7acec25141566c5874370 --patch b8033b8589d1cfa160f7acec25141566c5874370...3692f43cb668b5ba8ab323899deb7d114c3f0aca -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 5 packages (3 unique)
- `julia_110`
- `julia_111`
- `julia` = `julia_112` = `julia-stable`

### `aarch64-linux`

✅ → ✅ · 5 packages (3 unique)
- `julia_110`
- `julia_111`
- `julia` = `julia_112` = `julia-stable`

### `aarch64-darwin`

❌ → ❌ · 2 packages
- `julia_110`
- `julia_111`

✅ → ✅ · 3 packages (1 unique)
- `julia` = `julia_112` = `julia-stable`
