From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] rustc_1_97: use llvmPackages_22
Date: Tue, 03 Nov 2026 00:25:00 +0000
Message-ID: <582231.c6592030239@nixpkgs.nixlore.dev>
In-Reply-To: <582231@nixpkgs.nixlore.dev>
References: <582231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582231#issuecomment-6592030239
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · f8f463011762f44b241c63b419af9fa099d0a970 → a4e2b45c102545cddc5fc25338ff1d62cf09706c
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f8f463011762f44b241c63b419af9fa099d0a970 --head 64aec40e18595d342f25f120069f2cb63c3947b4 --patch 64aec40e18595d342f25f120069f2cb63c3947b4...a4e2b45c102545cddc5fc25338ff1d62cf09706c
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 6 packages (3 unique)
- `tests.pnpm.pnpm_12_v4` = `pnpm_12.tests.pnpm.pnpm_12_v4`
- `tests.pnpm.pnpm_12_v5_gvs` = `pnpm_12.tests.pnpm.pnpm_12_v5_gvs`
- `tests.pnpm.pnpm_12_v5` = `pnpm_12.tests.pnpm.pnpm_12_v5`

✅ → ✅ · 31 packages (18 unique)
- `hath-rust`
- `mago`
- `matrix-authentication-service`
- `pnpm_12.tests.version`
- `pnpm_12`
- `signal-desktop.tests.application-launch`
- `signal-desktop`
- `umami.tests.umami`
- `umami`
- `vaultwarden-mysql`
- `vaultwarden-postgresql`
- `vaultwarden.tests.mysql` = `vaultwarden-mysql.tests.mysql` = `vaultwarden-sqlite.tests.mysql` = `vaultwarden-postgresql.tests.mysql`
- `vaultwarden.tests.postgresql` = `vaultwarden-mysql.tests.postgresql` = `vaultwarden-sqlite.tests.postgresql` = `vaultwarden-postgresql.tests.postgresql`
- `vaultwarden.tests.sqlite-backup` = `vaultwarden-mysql.tests.sqlite-backup` = `vaultwarden-sqlite.tests.sqlite-backup` = `vaultwarden-postgresql.tests.sqlite-backup`
- `vaultwarden.tests.sqlite` = `vaultwarden-mysql.tests.sqlite` = `vaultwarden-sqlite.tests.sqlite` = `vaultwarden-postgresql.tests.sqlite`
- `vaultwarden` = `vaultwarden-sqlite`
- `zizmor`
- `zulip`

### `aarch64-linux`

🚫 → 🚫 · 6 packages (3 unique)
- `tests.pnpm.pnpm_12_v4` = `pnpm_12.tests.pnpm.pnpm_12_v4`
- `tests.pnpm.pnpm_12_v5_gvs` = `pnpm_12.tests.pnpm.pnpm_12_v5_gvs`
- `tests.pnpm.pnpm_12_v5` = `pnpm_12.tests.pnpm.pnpm_12_v5`

✅ → ✅ · 31 packages (18 unique)
- `hath-rust`
- `mago`
- `matrix-authentication-service`
- `pnpm_12.tests.version`
- `pnpm_12`
- `signal-desktop.tests.application-launch`
- `signal-desktop`
- `umami.tests.umami`
- `umami`
- `vaultwarden-mysql`
- `vaultwarden-postgresql`
- `vaultwarden.tests.mysql` = `vaultwarden-mysql.tests.mysql` = `vaultwarden-sqlite.tests.mysql` = `vaultwarden-postgresql.tests.mysql`
- `vaultwarden.tests.postgresql` = `vaultwarden-mysql.tests.postgresql` = `vaultwarden-sqlite.tests.postgresql` = `vaultwarden-postgresql.tests.postgresql`
- `vaultwarden.tests.sqlite-backup` = `vaultwarden-mysql.tests.sqlite-backup` = `vaultwarden-sqlite.tests.sqlite-backup` = `vaultwarden-postgresql.tests.sqlite-backup`
- `vaultwarden.tests.sqlite` = `vaultwarden-mysql.tests.sqlite` = `vaultwarden-sqlite.tests.sqlite` = `vaultwarden-postgresql.tests.sqlite`
- `vaultwarden` = `vaultwarden-sqlite`
- `zizmor`
- `zulip`

### `aarch64-darwin`

🚫 → 🚫 · 8 packages (5 unique)
- `matrix-authentication-service`
- `signal-desktop.tests.application-launch`
- `tests.pnpm.pnpm_12_v4` = `pnpm_12.tests.pnpm.pnpm_12_v4`
- `tests.pnpm.pnpm_12_v5_gvs` = `pnpm_12.tests.pnpm.pnpm_12_v5_gvs`
- `tests.pnpm.pnpm_12_v5` = `pnpm_12.tests.pnpm.pnpm_12_v5`

✅ → ✅ · 10 packages (9 unique)
- `hath-rust`
- `mago`
- `pnpm_12.tests.version`
- `pnpm_12`
- `signal-desktop`
- `vaultwarden-mysql`
- `vaultwarden-postgresql`
- `vaultwarden` = `vaultwarden-sqlite`
- `zizmor`

❔ → ❔ · 16 packages (4 unique)
- `vaultwarden.tests.mysql` = `vaultwarden-mysql.tests.mysql` = `vaultwarden-sqlite.tests.mysql` = `vaultwarden-postgresql.tests.mysql`
- `vaultwarden.tests.postgresql` = `vaultwarden-mysql.tests.postgresql` = `vaultwarden-sqlite.tests.postgresql` = `vaultwarden-postgresql.tests.postgresql`
- `vaultwarden.tests.sqlite-backup` = `vaultwarden-mysql.tests.sqlite-backup` = `vaultwarden-sqlite.tests.sqlite-backup` = `vaultwarden-postgresql.tests.sqlite-backup`
- `vaultwarden.tests.sqlite` = `vaultwarden-mysql.tests.sqlite` = `vaultwarden-sqlite.tests.sqlite` = `vaultwarden-postgresql.tests.sqlite`
