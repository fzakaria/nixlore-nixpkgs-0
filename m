From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: Fix pnpm packaging regression
Date: Fri, 24 Jul 2026 02:26:57 +0000
Message-ID: <544847.c5065548457@nixpkgs.nixlore.dev>
In-Reply-To: <544847@nixpkgs.nixlore.dev>
References: <544847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544847#issuecomment-5065548457
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 95b1ffcd8119608142b9a0cea3b5257de6703f81 → c920197e1b8e63c2310ba1ae42d703fb0fab76f4

Expand this for a reproducible command.
```sh
npb --base 95b1ffcd8119608142b9a0cea3b5257de6703f81 --head e4221a4c160430e953f1104acee3cf803715a67e --patch e4221a4c160430e953f1104acee3cf803715a67e...c920197e1b8e63c2310ba1ae42d703fb0fab76f4 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages (4 unique)
- `tdarr-node`
- `tdarr-server`
- `tdarr.tests.nixos` = `tdarr-node.tests.nixos` = `tdarr-server.tests.nixos`
- `tdarr`

### `aarch64-linux`

✅ → ✅ · 6 packages (4 unique)
- `tdarr-node`
- `tdarr-server`
- `tdarr.tests.nixos` = `tdarr-node.tests.nixos` = `tdarr-server.tests.nixos`
- `tdarr`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `tdarr-node`
- `tdarr-server`
- `tdarr`

❔ → ❔ · 3 packages (1 unique)
- `tdarr.tests.nixos` = `tdarr-node.tests.nixos` = `tdarr-server.tests.nixos`
