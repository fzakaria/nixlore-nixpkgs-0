From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: use cacert bundle instead of vendored CA bundle
Date: Sat, 31 Oct 2026 19:51:54 +0000
Message-ID: <578574.c6548342678@nixpkgs.nixlore.dev>
In-Reply-To: <578574@nixpkgs.nixlore.dev>
References: <578574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578574#issuecomment-6548342678
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 0902813ddfb7cc6c557221ac5b25c994e73cff9d → 8059d2e61564eebe251f34ab69a4cbdda2eea8e1

Expand this for a reproducible command.
```sh
npb --base 0902813ddfb7cc6c557221ac5b25c994e73cff9d --head 8915027df75d0403ef013dd0cbf09ff3c602fd03 --patch 8915027df75d0403ef013dd0cbf09ff3c602fd03...8059d2e61564eebe251f34ab69a4cbdda2eea8e1 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages (4 unique)
- `julia_110`
- `julia_111`
- `julia_112`
- `julia` = `julia_113` = `julia-stable`

### `aarch64-linux`

❌ → ❌ · 3 packages (1 unique)
- `julia` = `julia_113` = `julia-stable`

✅ → ✅ · 3 packages
- `julia_110`
- `julia_111`
- `julia_112`

### `aarch64-darwin`

❌ → ❌ · 5 packages (3 unique)
- `julia_110`
- `julia_111`
- `julia` = `julia_113` = `julia-stable`

✅ → ✅ · 1 package
- `julia_112`
