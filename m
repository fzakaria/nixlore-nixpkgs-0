From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.reuse: unbreak"
Date: Fri, 30 Oct 2026 12:18:12 +0000
Message-ID: <580782.c6522662373@nixpkgs.nixlore.dev>
In-Reply-To: <580782@nixpkgs.nixlore.dev>
References: <580782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580782#issuecomment-6522662373
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · f0417bb0602c7e9fd4d76f933176d082fff47b7f → d62742f1f4aaa15d7662b550c729ca32c7d7b80c

Expand this for a reproducible command.
```sh
npb --base f0417bb0602c7e9fd4d76f933176d082fff47b7f --head f0417bb0602c7e9fd4d76f933176d082fff47b7f --patch f0417bb0602c7e9fd4d76f933176d082fff47b7f...d62742f1f4aaa15d7662b550c729ca32c7d7b80c -s x86_64-linux -s aarch64-linux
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
- `python313Packages.reuse`

🚫 → ✅ · 2 packages
- `amberol`
- `sbomnix`

❌ → ✅ · 2 packages
- `python314Packages.reuse`
- `reuse`

### `aarch64-linux`

🚫 → 🚫 · 2 packages
- `python313Packages.reuse`
- `sbomnix`

🚫 → ✅ · 1 package
- `amberol`

❌ → ✅ · 2 packages
- `python314Packages.reuse`
- `reuse`
