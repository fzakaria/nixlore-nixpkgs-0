From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legit-web: make package easier to customize
Date: Mon, 27 Jul 2026 12:47:45 +0000
Message-ID: <540614.c5091477290@nixpkgs.nixlore.dev>
In-Reply-To: <540614@nixpkgs.nixlore.dev>
References: <540614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540614#issuecomment-5091477290
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · c6b4f51ed2fe246fe3ab1a6379027334145718f1 → 1d93f238c03dae59b30fc5c412797ae3d4d80e93

Expand this for a reproducible command.
```sh
npb --base c6b4f51ed2fe246fe3ab1a6379027334145718f1 --head e2e386909da660cb0c25a38f152dea6e52ae0cf7 --patch e2e386909da660cb0c25a38f152dea6e52ae0cf7...1d93f238c03dae59b30fc5c412797ae3d4d80e93 --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `legit-web`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `legit-web`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `legit-web`
