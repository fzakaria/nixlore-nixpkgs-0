From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-26.05] dolphin-emu: 2603a -> 2606a
Date: Mon, 07 Sep 2026 14:32:07 +0000
Message-ID: <558750.c5572140663@nixpkgs.nixlore.dev>
In-Reply-To: <558750@nixpkgs.nixlore.dev>
References: <558750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558750#issuecomment-5572140663
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 0099dd7f112b8ce3bb6ae56f88768dbec2bcc313 → 4b60de0c6b031d425bc82a936968c40bbb80b2cf

Expand this for a reproducible command.
```sh
npb --base 0099dd7f112b8ce3bb6ae56f88768dbec2bcc313 --head 714335f213f1ff08a83bcc73dd872af2abbeb020 --patch 714335f213f1ff08a83bcc73dd872af2abbeb020...4b60de0c6b031d425bc82a936968c40bbb80b2cf -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `dolphin-emu.tests.version`
- `dolphin-emu`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `dolphin-emu.tests.version`
- `dolphin-emu`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `dolphin-emu.tests.version`

✅ → ✅ · 1 package
- `dolphin-emu`
