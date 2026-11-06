From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix timing issues
Date: Fri, 06 Nov 2026 14:33:29 +0000
Message-ID: <583850.c6687296198@nixpkgs.nixlore.dev>
In-Reply-To: <583850@nixpkgs.nixlore.dev>
References: <583850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583850#issuecomment-6687296198
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 78ff400295bfdddb87b1e974099d6849bb0574f9 → 03f2cbb7b18c2a1e7c50a76064424de44cb34c1a
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 78ff400295bfdddb87b1e974099d6849bb0574f9 --head fb5c4451d5cf2f886dd2ef8c92704001a591a454 --patch fb5c4451d5cf2f886dd2ef8c92704001a591a454...03f2cbb7b18c2a1e7c50a76064424de44cb34c1a
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `atuin.tests.atuin-default-settings`
- `atuin.tests.atuin-programs`
- `atuin.tests.atuin`
- `atuin`

### `aarch64-linux`

🚫 → ✅ · 3 packages
- `atuin.tests.atuin-default-settings`
- `atuin.tests.atuin-programs`
- `atuin.tests.atuin`

❌ → ✅ · 1 package
- `atuin`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `atuin`

🚫 → ❔ · 3 packages
- `atuin.tests.atuin-default-settings`
- `atuin.tests.atuin-programs`
- `atuin.tests.atuin`
