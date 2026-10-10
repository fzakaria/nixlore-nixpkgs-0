From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: fix tests on musl
Date: Sat, 10 Oct 2026 19:18:08 +0000
Message-ID: <572337.c6101236864@nixpkgs.nixlore.dev>
In-Reply-To: <572337@nixpkgs.nixlore.dev>
References: <572337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572337#issuecomment-6101236864
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 62ad4c2a59a51a441cefcf1dd3ed886464adc97d → 1bc29c0e286fa4b4ba630b0e1afe3f69bf201fb4

Expand this for a reproducible command.
```sh
npb --base 62ad4c2a59a51a441cefcf1dd3ed886464adc97d --head fd63ca2d4ddab8484241df55d8c9daa300cf31f7 --patch fd63ca2d4ddab8484241df55d8c9daa300cf31f7...1bc29c0e286fa4b4ba630b0e1afe3f69bf201fb4 -p pkgsMusl.sqlite -p lixStatic -p nixStatic -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `lixStatic`

🚫 → 🚫 · 4 packages
- `nixStatic.tests.nixi686`
- `nixStatic.tests.nixpkgs-lib`
- `nixStatic.tests.pkg-config`
- `nixStatic`

✅ → ✅ · 5 packages
- `nixStatic.tests.nix-fallback-paths`
- `nixStatic.tests.srcVersion`
- `pkgsMusl.sqlite.tests.sqldiff`
- `pkgsMusl.sqlite.tests.sqlite-analyzer`
- `pkgsMusl.sqlite.tests.sqlite-rsync`

🚫 → ✅ · 2 packages
- `pkgsMusl.sqlite.tests.sqlalchemy`
- `pkgsMusl.sqlite.tests.tinysparql`

❌ → ✅ · 1 package
- `pkgsMusl.sqlite`

### `aarch64-linux`

❌ → ❌ · 1 package
- `lixStatic`

🚫 → 🚫 · 3 packages
- `nixStatic.tests.nixpkgs-lib`
- `nixStatic.tests.pkg-config`
- `nixStatic`

✅ → ✅ · 5 packages
- `nixStatic.tests.nix-fallback-paths`
- `nixStatic.tests.srcVersion`
- `pkgsMusl.sqlite.tests.sqldiff`
- `pkgsMusl.sqlite.tests.sqlite-analyzer`
- `pkgsMusl.sqlite.tests.sqlite-rsync`

🚫 → ✅ · 2 packages
- `pkgsMusl.sqlite.tests.sqlalchemy`
- `pkgsMusl.sqlite.tests.tinysparql`

❌ → ✅ · 1 package
- `pkgsMusl.sqlite`

### `aarch64-darwin`

🚫 → 🚫 · 4 packages
- `lixStatic`
- `nixStatic.tests.nixpkgs-lib`
- `nixStatic.tests.pkg-config`
- `nixStatic`

⏩ → ⏩ · 1 package
- `pkgsMusl.sqlite`

✅ → ✅ · 2 packages
- `nixStatic.tests.nix-fallback-paths`
- `nixStatic.tests.srcVersion`
