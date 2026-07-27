From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] seafile-server: init at 13.0.28 and add NixOS module
Date: Mon, 27 Jul 2026 13:29:00 +0000
Message-ID: <523494.c5091939770@nixpkgs.nixlore.dev>
In-Reply-To: <523494@nixpkgs.nixlore.dev>
References: <523494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523494#issuecomment-5091939770
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 445681e1dc83689cdfa84c5552d78627a9bac497 → 73129f1f4f5962bde14175c346bc800c6b365c80

Expand this for a reproducible command.
```sh
npb --base 445681e1dc83689cdfa84c5552d78627a9bac497 --head 68d5926e4bf39c40166aaf51212d87fb1ccda3f3 --patch 68d5926e4bf39c40166aaf51212d87fb1ccda3f3...73129f1f4f5962bde14175c346bc800c6b365c80 --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → 🚫 · 1 package
- `seafile-server`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 2 packages
- `python313Packages.python-cas`
- `python314Packages.python-cas`

### `aarch64-linux`

➖ → 🚫 · 1 package
- `seafile-server`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 2 packages
- `python313Packages.python-cas`
- `python314Packages.python-cas`

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `python313Packages.python-cas`
- `python314Packages.python-cas`
