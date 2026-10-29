From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reuse: unbreak
Date: Thu, 29 Oct 2026 21:49:57 +0000
Message-ID: <580693.c6509131646@nixpkgs.nixlore.dev>
In-Reply-To: <580693@nixpkgs.nixlore.dev>
References: <580693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580693#issuecomment-6509131646
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 98a90f3f6d46ea1f03b4f30e24c5edd76f9fea52 → 56a93785335cfef11a7d9587c5704f34486846aa

Expand this for a reproducible command.
```sh
npb --base 98a90f3f6d46ea1f03b4f30e24c5edd76f9fea52 --head 19f620c474525f25fb2302bff6176c0952c6cd1f --patch 19f620c474525f25fb2302bff6176c0952c6cd1f...56a93785335cfef11a7d9587c5704f34486846aa -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 1 package
- `sbomnix`

🚫 → ✅ · 1 package
- `amberol`

❌ → ✅ · 3 packages
- `python313Packages.reuse`
- `python314Packages.reuse`
- `reuse`

### `aarch64-linux`

🚫 → 🚫 · 1 package
- `sbomnix`

🚫 → ✅ · 1 package
- `amberol`

❌ → ✅ · 3 packages
- `python313Packages.reuse`
- `python314Packages.reuse`
- `reuse`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `sbomnix`

❌ → ✅ · 3 packages
- `python313Packages.reuse`
- `python314Packages.reuse`
- `reuse`
