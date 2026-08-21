From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20251212 -> 20260812
Date: Fri, 21 Aug 2026 02:19:01 +0000
Message-ID: <554829.c5364395161@nixpkgs.nixlore.dev>
In-Reply-To: <554829@nixpkgs.nixlore.dev>
References: <554829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554829#issuecomment-5364395161
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 15c0c8aac1e5bdeb6cb4fc46b182e9a869b1de88 → e37d5b48928fb8bcc23dfd42b227d83ad9135856

Expand this for a reproducible command.
```sh
npb --base 15c0c8aac1e5bdeb6cb4fc46b182e9a869b1de88 --head 9b8f11a4638c910374042f478beb9baa2bda53fa --patch 9b8f11a4638c910374042f478beb9baa2bda53fa...e37d5b48928fb8bcc23dfd42b227d83ad9135856 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `gnome-photos.tests.installed-tests`

✅ → ✅ · 40 packages (38 unique)
- `cheese`
- `cinnamon-gsettings-overrides`
- `code-nautilus`
- `collision`
- `dropbox-cli`
- `eiciel`
- `file-roller`
- `gnome-boxes`
- `gnome-control-center`
- `gnome-music`
- `gnome-photos`
- `gnome-terminal.tests.test`
- `gnome-terminal`
- `gnomeExtensions.desktop-icons-ng-ding.tests.gnome-extensions` = `gnomeExtensions.gtk4-desktop-icons-ng-ding.tests.gnome-extensions`
- `gnomeExtensions.desktop-icons-ng-ding`
- `gnomeExtensions.gtk4-desktop-icons-ng-ding`
- `grilo-plugins`
- `guestfs-tools`
- `insync-nautilus`
- `libosinfo`
- `localsearch`
- `nautilus-open-any-terminal`
- `nautilus-open-in-blackbox`
- `nautilus-python`
- `nautilus`
- `nemo-fileroller`
- `nemo-with-extensions`
- `osinfo-db`
- `pantheon.file-roller-contract`
- `papers`
- `phosh-mobile-settings`
- `phosh.tests.phosh` = `phosh-mobile-settings.tests.phosh`
- `phosh`
- `themechanger`
- `totem`
- `virt-manager`
- `virt-v2v.tests.version`
- `virt-v2v`

### `aarch64-linux`

✅ → ❌ · 2 packages (1 unique)
- `gnomeExtensions.desktop-icons-ng-ding.tests.gnome-extensions` = `gnomeExtensions.gtk4-desktop-icons-ng-ding.tests.gnome-extensions`

❌ → ❌ · 1 package
- `gnome-photos.tests.installed-tests`

✅ → ✅ · 33 packages (32 unique)
- `cheese`
- `cinnamon-gsettings-overrides`
- `code-nautilus`
- `collision`
- `eiciel`
- `file-roller`
- `gnome-boxes`
- `gnome-control-center`
- `gnome-music`
- `gnome-photos`
- `gnome-terminal.tests.test`
- `gnome-terminal`
- `gnomeExtensions.desktop-icons-ng-ding`
- `gnomeExtensions.gtk4-desktop-icons-ng-ding`
- `grilo-plugins`
- `libosinfo`
- `localsearch`
- `nautilus-open-any-terminal`
- `nautilus-open-in-blackbox`
- `nautilus-python`
- `nautilus`
- `nemo-fileroller`
- `nemo-with-extensions`
- `osinfo-db`
- `pantheon.file-roller-contract`
- `papers`
- `phosh-mobile-settings`
- `phosh.tests.phosh` = `phosh-mobile-settings.tests.phosh`
- `phosh`
- `themechanger`
- `totem`
- `virt-manager`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `libosinfo`
- `osinfo-db`
- `virt-manager`
