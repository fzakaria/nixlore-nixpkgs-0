From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrtr-glib: 1.2.2 -> 1.4.0
Date: Sun, 06 Sep 2026 00:17:05 +0000
Message-ID: <531104.c5555734902@nixpkgs.nixlore.dev>
In-Reply-To: <531104@nixpkgs.nixlore.dev>
References: <531104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531104#issuecomment-5555734902
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 2635190ffdbc499abb44b187460b1ed97755b5a5 → a734897cbe8f60b361c7b376e749a3727adcd70b

Expand this for a reproducible command.
```sh
npb --base 2635190ffdbc499abb44b187460b1ed97755b5a5 --head a734897cbe8f60b361c7b376e749a3727adcd70b -p libqrtr-glib -p libqmi -p fwupd -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 5 packages
- `fwupd.tests.installedTests`
- `fwupd.tests.passthruMatches`
- `fwupd`
- `libqmi`
- `libqrtr-glib`

### `aarch64-linux`

✅ → ✅ · 5 packages
- `fwupd.tests.installedTests`
- `fwupd.tests.passthruMatches`
- `fwupd`
- `libqmi`
- `libqrtr-glib`

### `aarch64-darwin`

⏩ → ⏩ · 3 packages (1 unique)
- `fwupd` = `libqmi` = `libqrtr-glib`
