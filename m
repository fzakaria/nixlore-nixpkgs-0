From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Mon, 27 Jul 2026 12:46:04 +0000
Message-ID: <542647.c5091459621@nixpkgs.nixlore.dev>
In-Reply-To: <542647@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#issuecomment-5091459621
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · acc5fb904035c2c354774d9580ce8ef03308c548 → 062612723c81a1a2e53d7385be6fa55314b9f44f

Expand this for a reproducible command.
```sh
npb --base acc5fb904035c2c354774d9580ce8ef03308c548 --head dfff4c9fca7c116a2cd1e5295b5ec04002c3fb35 --patch dfff4c9fca7c116a2cd1e5295b5ec04002c3fb35...062612723c81a1a2e53d7385be6fa55314b9f44f -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `coqPackages.coq-lsp`

➖ → ✅ · 3 packages
- `python313Packages.pytanque`
- `python314Packages.pytanque`
- `rocq-mcp`

### `aarch64-linux`

✅ → ✅ · 1 package
- `coqPackages.coq-lsp`

➖ → ✅ · 3 packages
- `python313Packages.pytanque`
- `python314Packages.pytanque`
- `rocq-mcp`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `coqPackages.coq-lsp`

➖ → ✅ · 3 packages
- `python313Packages.pytanque`
- `python314Packages.pytanque`
- `rocq-mcp`
