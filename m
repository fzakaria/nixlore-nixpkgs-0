From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sportstracker
Date: Wed, 01 Jul 2026 13:35:39 +0000
Message-ID: <537430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537430
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

When I launch sudo nixos-rebuild, it fails with the following error copied in the log field below.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/333451329

### Relevant log output
```console
error: builder for '/nix/store/k396qrplvgrbhkd18y5v1mnvs5zyjmmg-sportstracker-8.0.1.drv' failed with exit code 1;
       last 25 log lines:
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[5,8] Unresolved reference: javafx
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[8,8] Unresolved reference: javafx
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[20,29] Unresolved reference: StackPane
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[22,27] Unresolved reference: WebView
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[23,28] Unresolved reference: WebEngine
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[31,14] Unresolved reference: children
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[42,61] Unresolved reference: Worker
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[43,51] Unresolved reference: Worker
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[45,60] Cannot infer a type for this parameter. Please specify it explicitly.
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[45,63] Cannot infer a type for this parameter. Please specify it explicitly.
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[45,66] Cannot infer a type for this parameter. Please specify it explicitly.
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[47,29] Unresolved reference: Worker
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[51,29] Unresolved reference: Worker
       > [ERROR] /build/source/leafletmap/src/main/kotlin/de/saring/leafletmap/LeafletMapView.kt:[51,67] Unresolved reference: Worker
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
       > [ERROR]
       > [ERROR] After correcting the problems, you can resume the build with the command
       > [ERROR]   mvn <args> -rf :leafletmap
       >
       For full logs, run:
           nix log /nix/store/k396qrplvgrbhkd18y5v1mnvs5zyjmmg-sportstracker-8.0.1.drv
error: 1 dependencies of derivation '/nix/store/grgzqa668ca5r2pb1cpnp6ndwv60wcrr-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jd54w2w13r4d7l5x8qzpda31qpjfgq8i-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/16mqfm6d6z8wh3ji8g7sd3fscdcxiknd-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s7jmhpf3sxwry6fd011y3h5j19dgpr3r-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9kg357c3q8ckbyb08jkgqgir4nad2vfr-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/km42f9ky565dackjrjc5z1m40rlbi4hc-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y95dazsgflf58rfk7mmzmwhb9jb2k133-nixos-system-ThinkPadT470-Gnome-26.05.20260630.95ca1e2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wwf4ac63b4v094phrwshpdkn1b10ma99-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5ia7pnisc9hsvjnp6bwz4xlhc3vhwswm-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vjqafbdlk1cxiaaan30lyjkj7pvvckf0-etc-pam-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v8bjbn3vp8nhwkmmqdr7vnkr81dd4fhv-set-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w2ih2nw9nl8hk6x2ajjcpz7gbsfffiaq-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qgvkdh3977c5998j5m97xd0hw8grgm9h-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/27qwc87nyr1966pnfl54hq2fbqcv9p4b-nixos-system-ThinkPadT470-26.05.20260630.95ca1e2.drv' failed to build
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source'
these 6 paths will be fetched (0.80 MiB download, 12.31 MiB unpacked):
  /nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47
  /nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01
  /nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1
  /nix/store/ilblcn1dkvzghcr2yk3av6jxn5rk1iqw-patchelf-0.15.2
  /nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux
  /nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/ilblcn1dkvzghcr2yk3av6jxn5rk1iqw-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47' from 'https://cache.nixos.org'...
copying path '/nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/thatoo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/thatoo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/thatoo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/thatoo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/thatoo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@TomaSajt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537430
