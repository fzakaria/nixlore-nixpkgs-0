From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: set preferLocalBuild for check-sshd-config derivation
Date: Mon, 27 Jul 2026 12:53:39 +0000
Message-ID: <492556.c5091534840@nixpkgs.nixlore.dev>
In-Reply-To: <492556@nixpkgs.nixlore.dev>
References: <492556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492556#issuecomment-5091534840
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 59e1bf916417ed67e9ef4a0fe54137154d25fe62 → 8374618d3289235ee8e9a6b6598042fbb3e4d31a

Expand this for a reproducible command.
```sh
npb --base 59e1bf916417ed67e9ef4a0fe54137154d25fe62 --head cd3ece3061f5923097bd2ecd917e1d4b64801039 --patch cd3ece3061f5923097bd2ecd917e1d4b64801039...8374618d3289235ee8e9a6b6598042fbb3e4d31a --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

No changes.
