From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Mon, 20 Jul 2026 02:33:10 +0000
Message-ID: <543611.r4731880263@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#pullrequestreview-4731880263
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

Also, Winetricks back to not working for some reason. 1.22.8 working fine.
```
INFO: umu-launcher version 1.4.1 (3.14.6 (main, Jun 10 2026, 10:03:53) [GCC 15.2.0])
INFO: steamrt4 updates disabled, skipping
INFO: Failed to find bus name com.steampowered.App7e6f014fbcdc7010220acb8e9046e4b1 (retry 1)
INFO: Failed to find bus name com.steampowered.App7e6f014fbcdc7010220acb8e9046e4b1 (retry 2)
INFO: Failed to find bus name com.steampowered.App7e6f014fbcdc7010220acb8e9046e4b1 (retry 3)
INFO: Failed to find bus name com.steampowered.App7e6f014fbcdc7010220acb8e9046e4b1 (retry 4)
INFO: Failed to find bus name com.steampowered.App7e6f014fbcdc7010220acb8e9046e4b1 (retry 5)
INFO: Running 'Proton-CachyOS Latest' using runtime 'steamrt4'
INFO: Running 'steamrt4' using runtime 'host'
pressure-vessel-wrap[906613]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[906613]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[906613]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[906613]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pv-adverb[906740]: W: Cannot create temporary directory for platform specific libraries: mkdirat: No such file or directory
pv-adverb[906740]: W: Cannot create temporary directory for locales: mkdirat: No such file or directory
ProtonFixes[906744] INFO: Running protonfixes on "cachyos-11.0-20260702-slr", build at 2026-07-12 13:13:10+00:00.
ProtonFixes[906744] INFO: Running checks
ProtonFixes[906744] INFO: All checks successful
ProtonFixes[906744] WARN: Game title not found in CSV
ProtonFixes[906744] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: No store specified, using UMU database
ProtonFixes[906744] INFO: Using early stage global defaults for UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: No store specified, using UMU database
ProtonFixes[906744] INFO: Using early stage global protonfix for UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: Setting up FSR4 version default.
ProtonFixes[906744] WARN: Version mismatch between tracking file and prefix "drive_c/windows/system32/amdxcffx64.dll"
ProtonFixes[906744] INFO: Failed to validate "FSR4" files.
ProtonFixes[906744] INFO: Downloading upscaler file "amdxcffx64.dll"
ProtonFixes[906744] INFO: Automatic FSR4 upgrade enabled.
ProtonFixes[906744] INFO: Running protonfixes on "cachyos-11.0-20260702-slr", build at 2026-07-12 13:13:10+00:00.
ProtonFixes[906744] INFO: Running checks
ProtonFixes[906744] INFO: All checks successful
ProtonFixes[906744] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: No store specified, using UMU database
ProtonFixes[906744] INFO: Using main stage global defaults for UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: No store specified, using UMU database
ProtonFixes[906744] INFO: Using main stage global protonfix for UNKNOWN (winetricks-gui)
ProtonFixes[906744] INFO: Installing winetricks gui
ProtonFixes[906744] INFO: Using winetricks verb "gui"
mktemp: failed to create directory via template ‘/tmp/nix-shell-77650-1133003867/winetricks.XXXXXXXX’: No such file or directory
------------------------------------------------------
warning: temporary directory: '' ; does not exist
------------------------------------------------------
ProtonFixes[906744] WARN: Winetricks failed running verb "gui" with status 1.
Starting program with command-launcher service.
To run commands in the per-app container, use a command like:
/home/keenan/.local/share/umu/steamrt4/pressure-vessel/bin/steam-runtime-launch-client \
--bus-name=:1.210765 \
-- \
bash
ntsync: up and running.
```
## :white_check_mark: `nixpkgs-review` result for [#543611](https://github.com/NixOS/nixpkgs/pull/543611)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543611`
Commit: [`73226e200bd4312714bfbf899dafecc172569e83`](https://github.com/NixOS/nixpkgs/commit/73226e200bd4312714bfbf899dafecc172569e83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73226e200bd4312714bfbf899dafecc172569e83..pull/543611/head))
Merge: [`66e2ee9ceeb81652b1a6504c6aa0f8d183ce683b`](https://github.com/NixOS/nixpkgs/commit/66e2ee9ceeb81652b1a6504c6aa0f8d183ce683b)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/29702545462/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- faugus-launcher

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
