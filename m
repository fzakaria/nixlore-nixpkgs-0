From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] samba: 4.23.10 -> 4.25.1
Date: Fri, 06 Nov 2026 23:04:08 +0000
Message-ID: <583420.c6697974405@nixpkgs.nixlore.dev>
In-Reply-To: <583420@nixpkgs.nixlore.dev>
References: <583420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583420#issuecomment-6697974405
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 57f1c8965649ce5bcac5118a0d2e41f1fbdc56e5 → 33a7d9ade746f3635d31257d67a6436d814c2d92
```sh
npb -s aarch64-darwin --base 57f1c8965649ce5bcac5118a0d2e41f1fbdc56e5 --head 7bad46719cfe15961742a3d771052dc34e3f5a6b --patch 7bad46719cfe15961742a3d771052dc34e3f5a6b...33a7d9ade746f3635d31257d67a6436d814c2d92
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

🚫 → ❌ · 4 packages (2 unique)
- `sambaFull.tests.versionSambaTool` = `samba4Full.tests.versionSambaTool`
- `sambaFull.tests.version` = `samba4Full.tests.version`

❌ → ❌ · 6 packages (5 unique)
- `python313Packages.pysmbc`
- `python314Packages.pysmbc`
- `qemu_full.tests.qemu-tests`
- `samba.tests.version` = `samba4.tests.version`
- `termscp`

✅ → ✅ · 39 packages (34 unique)
- `aerc`
- `afew.tests.version`
- `afew`
- `enum4linux-ng`
- `enum4linux`
- `haskellPackages.notmuch`
- `legba`
- `lieer`
- `meli`
- `muchsync`
- `mujmap`
- `neomutt`
- `notifymuch`
- `notmuch-addrlookup`
- `notmuch-mailmover`
- `notmuch.tests.version` = `vimPlugins.notmuch-vim.tests.version`
- `notmuch` = `vimPlugins.notmuch-vim`
- `open5gs`
- `php82Extensions.smbclient`
- `php83Extensions.smbclient`
- `php85Extensions.smbclient`
- `phpExtensions.smbclient` = `php84Extensions.smbclient`
- `python313Packages.notmuch2`
- `python313Packages.notmuch`
- `python314Packages.notmuch2`
- `python314Packages.notmuch`
- `qemu_full`
- `quickemu.tests`
- `quickemu`
- `samba.tests.pkg-config` = `samba4.tests.pkg-config`
- `samba` = `samba4`
- `talloc`
- `tevent`
- `thc-hydra`

🚫 → ✅ · 2 packages (1 unique)
- `sambaFull.tests.pkg-config` = `samba4Full.tests.pkg-config`

❌ → ✅ · 2 packages (1 unique)
- `sambaFull` = `samba4Full`

❔ → ❔ · 4 packages (1 unique)
- `samba.tests.samba` = `samba4.tests.samba` = `sambaFull.tests.samba` = `samba4Full.tests.samba`
