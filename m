From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: fix Darwin build
Date: Sun, 11 Oct 2026 15:55:43 +0000
Message-ID: <572863.c6110846134@nixpkgs.nixlore.dev>
In-Reply-To: <572863@nixpkgs.nixlore.dev>
References: <572863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572863#issuecomment-6110846134
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 181328e41611bd4c63e719a4b34d2bdd5d494f09 → da5b133b13d296da5241707724cf7329aa42ca4b

Expand this for a reproducible command.
```sh
npb --base 181328e41611bd4c63e719a4b34d2bdd5d494f09 --head 00d671359e696454290f74064fe63e671afc562e --patch 00d671359e696454290f74064fe63e671afc562e...da5b133b13d296da5241707724cf7329aa42ca4b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.

### `aarch64-darwin`

❌ → ✅ · 1 package
- `chatgpt`
