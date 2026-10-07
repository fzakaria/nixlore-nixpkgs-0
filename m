From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: move path fixing to fixup phase
Date: Wed, 07 Oct 2026 15:20:43 +0000
Message-ID: <571352.c6040949286@nixpkgs.nixlore.dev>
In-Reply-To: <571352@nixpkgs.nixlore.dev>
References: <571352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571352#issuecomment-6040949286
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 095a331b872ba5ce73b3e7052cad038bc110ec55 → fb04a900f056c5a618538047cba0da3976f6870a

Expand this for a reproducible command.
```sh
npb --base 095a331b872ba5ce73b3e7052cad038bc110ec55 --head ca073ba9f3fda39b4fac383267c4849247483907 --patch ca073ba9f3fda39b4fac383267c4849247483907...fb04a900f056c5a618538047cba0da3976f6870a -s x86_64-linux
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
- `inter-nerdfont`
- `nerd-font-patcher`
