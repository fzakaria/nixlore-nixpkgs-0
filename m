From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.53.3 -> 3.54.0
Date: Sun, 11 Oct 2026 15:54:54 +0000
Message-ID: <572495.c6110838743@nixpkgs.nixlore.dev>
In-Reply-To: <572495@nixpkgs.nixlore.dev>
References: <572495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572495#issuecomment-6110838743
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 5a9fa12151ef8e32f2de9a97daf0c019b9fb90d4 → 7955589cfcccfd4c941090aec6a04441910c0246

Expand this for a reproducible command.
```sh
npb --base 5a9fa12151ef8e32f2de9a97daf0c019b9fb90d4 --head 7955589cfcccfd4c941090aec6a04441910c0246 -p sqlite -p sqldiff -p sqlite-analyzer -p sqlite-rsync -p sqlite-interactive -p pkgsMusl.sqlite -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 20 packages (12 unique)
- `pkgsMusl.sqlite.tests.sqlalchemy`
- `pkgsMusl.sqlite.tests.sqldiff`
- `pkgsMusl.sqlite.tests.sqlite-analyzer`
- `pkgsMusl.sqlite.tests.sqlite-rsync`
- `pkgsMusl.sqlite`
- `sqldiff` = `sqlite.tests.sqldiff` = `sqlite-interactive.tests.sqldiff`
- `sqlite-analyzer` = `sqlite.tests.sqlite-analyzer` = `sqlite-interactive.tests.sqlite-analyzer`
- `sqlite-interactive`
- `sqlite-rsync` = `sqlite.tests.sqlite-rsync` = `sqlite-interactive.tests.sqlite-rsync`
- `sqlite.tests.sqlalchemy` = `sqlite-interactive.tests.sqlalchemy`
- `sqlite.tests.tinysparql` = `sqlite-interactive.tests.tinysparql`
- `sqlite`

❔ → ❔ · 1 package
- `pkgsMusl.sqlite.tests.tinysparql`

### `aarch64-linux`

✅ → ✅ · 20 packages (12 unique)
- `pkgsMusl.sqlite.tests.sqlalchemy`
- `pkgsMusl.sqlite.tests.sqldiff`
- `pkgsMusl.sqlite.tests.sqlite-analyzer`
- `pkgsMusl.sqlite.tests.sqlite-rsync`
- `pkgsMusl.sqlite`
- `sqldiff` = `sqlite.tests.sqldiff` = `sqlite-interactive.tests.sqldiff`
- `sqlite-analyzer` = `sqlite.tests.sqlite-analyzer` = `sqlite-interactive.tests.sqlite-analyzer`
- `sqlite-interactive`
- `sqlite-rsync` = `sqlite.tests.sqlite-rsync` = `sqlite-interactive.tests.sqlite-rsync`
- `sqlite.tests.sqlalchemy` = `sqlite-interactive.tests.sqlalchemy`
- `sqlite.tests.tinysparql` = `sqlite-interactive.tests.tinysparql`
- `sqlite`

❔ → ❔ · 1 package
- `pkgsMusl.sqlite.tests.tinysparql`

### `aarch64-darwin`

⏩ → ⏩ · 1 package
- `pkgsMusl.sqlite`

✅ → ✅ · 13 packages (6 unique)
- `sqldiff` = `sqlite.tests.sqldiff` = `sqlite-interactive.tests.sqldiff`
- `sqlite-analyzer` = `sqlite.tests.sqlite-analyzer` = `sqlite-interactive.tests.sqlite-analyzer`
- `sqlite-interactive`
- `sqlite-rsync` = `sqlite.tests.sqlite-rsync` = `sqlite-interactive.tests.sqlite-rsync`
- `sqlite.tests.sqlalchemy` = `sqlite-interactive.tests.sqlalchemy`
- `sqlite`
