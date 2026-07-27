From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresidfp: 1.1.1 -> 1.1.2
Date: Mon, 27 Jul 2026 12:42:44 +0000
Message-ID: <545672.c5091426585@nixpkgs.nixlore.dev>
In-Reply-To: <545672@nixpkgs.nixlore.dev>
References: <545672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545672#issuecomment-5091426585
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 94a9730314351929f8e4ca5dd28d461f87e7ba76 → 990ad6d2d39bf9b35c19ea9224037927677e4b22

Expand this for a reproducible command.
```sh
npb --base 94a9730314351929f8e4ca5dd28d461f87e7ba76 --head 2252d3e2ad46674729a4fecad7dcb0ddb79af1b8 --patch 2252d3e2ad46674729a4fecad7dcb0ddb79af1b8...990ad6d2d39bf9b35c19ea9224037927677e4b22 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 12 packages (11 unique)
- `audacious-plugins`
- `audacious`
- `libresidfp.tests.pkg-config`
- `libresidfp`
- `libsidplayfp.tests.pkg-config`
- `libsidplayfp`
- `qmmp`
- `qmplay2-qt5`
- `qmplay2` = `qmplay2-qt6`
- `sidplayfp.tests.version`
- `sidplayfp`

### `aarch64-linux`

✅ → ✅ · 12 packages (11 unique)
- `audacious-plugins`
- `audacious`
- `libresidfp.tests.pkg-config`
- `libresidfp`
- `libsidplayfp.tests.pkg-config`
- `libsidplayfp`
- `qmmp`
- `qmplay2-qt5`
- `qmplay2` = `qmplay2-qt6`
- `sidplayfp.tests.version`
- `sidplayfp`

### `aarch64-darwin`

✅ → ✅ · 6 packages
- `libresidfp.tests.pkg-config`
- `libresidfp`
- `libsidplayfp.tests.pkg-config`
- `libsidplayfp`
- `sidplayfp.tests.version`
- `sidplayfp`
