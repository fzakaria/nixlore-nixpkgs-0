From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc: fix grammar and typos in 26.11 release notes
Date: Wed, 25 Nov 2026 12:44:40 +0000
Message-ID: <593045.patch.b7f94539f15c@nixpkgs.nixlore.dev>
In-Reply-To: <593045@nixpkgs.nixlore.dev>
References: <593045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593045/commits/b7f94539f15c78cefdd10ca3dbb3fc6f7d794bc4
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: Ie4eb8fbb4c2bf62f1106c792600ec8486a6a6964
---
 doc/release-notes/rl-2611.section.md          | 48 ++++++++--------
 .../manual/release-notes/rl-2611.section.md   | 56 +++++++++----------
 2 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0982e1779b4d..1f297cd4bbe7 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -66,7 +66,7 @@
 
 - `readest` now uses CEF instead of WebKitGTK on Linux. Wayland sessions require XWayland.
 
-- `paperless-manage` now uses `runuser` instead of automatically calling `sudo` to set user/group before running. Invoke the script with `sudo paperless-manage` or an equivalent elevation tool of your choice
+- `paperless-manage` now uses `runuser` instead of automatically calling `sudo` to set the user and group before running. Invoke the script with `sudo paperless-manage` or an equivalent elevation tool of your choice.
 
 - OpenSSL now prefers the system CA bundle at `/etc/ssl/certs/ca-certificates.crt` on both Linux and Darwin, falling back to `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt` only when the system bundle is absent.
   Previously, Darwin used the default Nix profile bundle directly.
@@ -81,9 +81,9 @@
 
   See the [upstream changelog](https://github.com/sharkdp/hyperfine/blob/v2.0.0/CHANGELOG.md#v200) for details.
 
-- `atlantis` has been updated to v0.49.0 which includes a number of breaking
-    changes to address security vulnerabilities. A fully list is available in
-    the [v0.49.0 release page](https://github.com/runatlantis/atlantis/releases/tag/v0.49.0)
+- `atlantis` has been updated to v0.49.0, which includes a number of breaking
+  changes to address security vulnerabilities. A full list is available on
+  the [v0.49.0 release page](https://github.com/runatlantis/atlantis/releases/tag/v0.49.0).
 
 - `yeswiki` has been updated from 4.4.2 to 4.6.7 and now requires PHP 8.3 or newer.
   The release also removes legacy JSONP endpoints and changes several security-sensitive operations from GET to POST with CSRF tokens.
@@ -127,7 +127,7 @@
 
 - `praat` has been updated to `7.x.x`, which changes the location of the settings file, buttons file, and plug-ins to standardized locations for each platform. This is a breaking change for plug-in writers and users of the sendpraat subroutine.
 
-- `astal`, `ags` and `ags_1` have been dropped, as they were largely untested and the main and only consumer (`hyprpanel`) has been also dropped. Instead, use upstream flake.
+- `astal`, `ags` and `ags_1` have been dropped, as they were largely untested and their only consumer (`hyprpanel`) has also been dropped. Instead, use the upstream flake.
 
 - `databricks-cli` has been updated from `0.290.2` to `1.x.x`, the first major release. OAuth tokens for interactive logins (`auth_type = databricks-cli`) are now stored in the OS-native secure store by default (Secret Service on Linux) instead of `~/.databricks/token-cache.json`; cached tokens from older versions are not migrated, so run `databricks auth login` once per profile after upgrading. To keep the previous file-backed storage, set `DATABRICKS_AUTH_STORAGE=plaintext` or add `auth_storage = plaintext` under `[__settings__]` in `~/.databrickscfg`. Additionally, the `vector_search_endpoints` DABs resource renamed `min_qps` to `target_qps` (and the `vector-search-endpoints` command renamed `--min-qps` to `--target-qps`). See the [upstream changelog](https://github.com/databricks/cli/blob/main/CHANGELOG.md) for details.
 
@@ -160,12 +160,12 @@
   On Linux, the default data directory changes from `$XDG_CONFIG_HOME/GUI.for.SingBox/data` to `$XDG_DATA_HOME/GUI.for.SingBox` (by default, `~/.config/GUI.for.SingBox/data` and `~/.local/share/GUI.for.SingBox`, respectively).
   Existing data needs to be migrated manually.
 
-- `xray` The `allowInsecure` option is no longer supported.
+- The `allowInsecure` option in `xray` is no longer supported.
 
 - `buildGoModule.goModules` now sets `__structuredAttrs = true;` and `strictDeps = true;` Out-of-tree packages passing arguments incompatible with structured attributes should convert them to be compatible.
 
 - `gotosocial` has been updated to 0.22.0. This release contains a very long database migration, which should not be cancelled or interrupted under any circumstances.
- -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
+  - Postgres users: Following the migration, if you encounter slowdowns on Postgres specifically (i.e., timing out while loading timelines), you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
 
 - `lean` now refers to Lean 4 instead of Lean 3.
   Lean 3 is unmaintained and has been removed from Nixpkgs.
@@ -234,7 +234,7 @@
   - `dsearch` to `dux-search`
   - `dgop` to `dux-gop`
 
-  The old package names remain available as deprecated aliases, executable names are unchanged.
+  The old package names remain available as deprecated aliases; executable names are unchanged.
   Dux Shell now uses `dms` instead of `DankMaterialShell` for its XDG configuration, state, and cache directories.
 
 - `zerofs` has been updated from `1.x` to `2.x` which is a breaking change. Volumes created by earlier releases are refused at open with a clear error. There is no migration tool; older volumes remain readable and writable by the release that created them.
@@ -245,13 +245,13 @@
 
 - `keycloak.plugins.keycloak-metrics-spi` has been removed. Keycloak exposes Prometheus metrics natively on its management interface; enable them with the `metrics-enabled` setting (and `event-metrics-user-enabled` for login and event counters). See [Gaining insights with metrics](https://www.keycloak.org/observability/configuration-metrics).
 
-- `alps` has been rewritten upstream, see [upstream repository](https://github.com/migadu/alps) for documentation.
+- `alps` has been rewritten upstream. See the [upstream repository](https://github.com/migadu/alps) for documentation.
 
 - `writers.makeDataWriter` has been removed. It has been deprecated since 2023. Use `pkgs.writeTextFile` instead.
 
-- `bosun` has been removed as it is no longer maintained upstream. the corresponding monitoring options has been removed.
+- `bosun` has been removed as it is no longer maintained upstream. The corresponding monitoring options have been removed.
 
-- `python3Packages.starlette-admin` v1.0.0 has released, which mainly refactors internals and adds a large set of new features. The high-level API is mostly unchanged, but users migrating from v0.17 may want to view [the migration guide](https://jowilf.github.io/starlette-admin/migration/#from-017x-to-100).
+- `python3Packages.starlette-admin` v1.0.0 has been released. It mainly refactors internals and adds a large set of new features. The high-level API is mostly unchanged, but users migrating from v0.17 may want to view [the migration guide](https://jowilf.github.io/starlette-admin/migration/#from-017x-to-100).
 
 - `uhttpmock` providing 0.0 ABI was removed. `uhttpmock_1_0` providing 1.0 ABI was renamed to `uhttpmock` and `uhttpmock_1_0` was kept as an alias.
 
@@ -346,7 +346,7 @@
 
 - `buildFHSEnvChroot` has been removed after deprecation in 23.05.
 
-- `leafnode` has been removed, as it was an unmaintained alpha-release of leafnode 2 and has a dependency on the EOL PRCE-library. Consider using `leafnode1` instead, which is still maintained.
+- `leafnode` has been removed, as it was an unmaintained alpha release of leafnode 2 and depended on the end-of-life PCRE library. Consider using `leafnode1` instead, which is still maintained.
 
 - `gh-actions-cache` has been removed since its functionality has been integrated directly into `gh` (`gh cache`). See [upstream readme](https://github.com/actions/gh-actions-cache).
 
@@ -372,7 +372,7 @@
 
 - `iocaine` has been updated to `3.5.1`.
 
-- `lk-jwt-service` has been updated past `0.5.0`, the `LIVEKIT_FULL_ACCESS_HOMESERVERS` config option is no longer optional.
+- `lk-jwt-service` has been updated past `0.5.0`. The `LIVEKIT_FULL_ACCESS_HOMESERVERS` config option is no longer optional.
 
 - `librest` providing 0.7 ABI was removed. `librest_1_0` providing 1.0 ABI was renamed to `librest` and `librest_1_0` was kept as an alias.
 
@@ -386,9 +386,9 @@
 
 - `lua`, `lua5` and `luaPackages` now resolve to Lua 5.5.
 
-- `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PRCE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
+- `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PCRE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
 
-- `hostapd` was upgraded to version 2.12+, which moves move supported, basic, and beacon transmission rate configuration to be at BSS level instead of per-radio for all BSSs. Refer to the [upstream example config](https://git.w1.fi/cgit/hostap/plain/hostapd/hostapd.conf) for details.
+- `hostapd` was upgraded to version 2.12+, which moves supported, basic, and beacon transmission rate configuration to the BSS level instead of the radio level for all BSSs. Refer to the [upstream example config](https://git.w1.fi/cgit/hostap/plain/hostapd/hostapd.conf) for details.
 
 - `pnpm_10` was upgraded to version 10.34.1+, which introduced stricter integrity checks. If you encounter `ERR_PNPM_MISSING_TARBALL_INTEGRITY`, you can fall back to the older `pnpm_10_34_0`.
 
@@ -410,9 +410,9 @@
   for details.
 
 - `services.opencloud.package` now requires explicit package selection. Possibilities are `opencloud` (the previous default) and `opencloud-production` to reflect [upstream release cycle](https://docs.opencloud.eu/docs/admin/resources/lifecycle/).
- - Users updating from `nixos-26.05` will prefer the new `opencloud-production` package.
- - Users updating from `nixos-unstable` will prefer to keep using the existing `opencloud` package.
- - Please note upstream does not support downgrading existing installations. Switching from `opencloud` to `opencloud-production` is considered a downgrade.
+  - Users updating from `nixos-26.05` will prefer the new `opencloud-production` package.
+  - Users updating from `nixos-unstable` will prefer to keep using the existing `opencloud` package.
+  - Please note that upstream does not support downgrading existing installations. Switching from `opencloud` to `opencloud-production` is considered a downgrade.
 
 - `makeSetupHook` now uses structured attributes and only makes substitutions based on the values of the `substitutions` argument - other derivation attributes are no longer considered.
 
@@ -441,15 +441,15 @@
 
 - `gearlever` has been updated to 4.x.x featuring a new FTP update system and a new update UI. See the [changelog](https://gearlever.mijorus.it/changelog) for more information.
 
-- `buildPythonPackage` and `buildPythonApplication` now uses `meta.problems.unsupportedPython` to mark Python packages with unsupported Python interpreters.
+- `buildPythonPackage` and `buildPythonApplication` now use `meta.problems.unsupportedPython` to mark Python packages with unsupported Python interpreters.
   - The `disabled` argument automatically converts to `meta.problems.unsupportedPython` with the default message.
   - Overriding the `disabled` argument or the `passthru.disabled` attribute is deprecated.
     Add/remove `meta.problems.unsupportedPython` instead.
   - `<pkg> ? meta.problems.unsupportedPython` is now the canonical way to identify if the package uses an incompatible Python interpreter.
     The `passthru.disabled` attribute is deprecated and will be removed in future releases.
 
-- `buildPythonPackage` and `buildPythonApplication` no longer provides compatibility support to the deprecated `stdenv` argument.
-  Passing such argument now results in an evaluation error.
+- `buildPythonPackage` and `buildPythonApplication` no longer support the deprecated `stdenv` argument.
+  Passing this argument now results in an evaluation error.
 
 - `gitbeaker-cli` has been updated from `43.8.0` to `44.x.x`. See the [release notes](https://github.com/jdalrymple/gitbeaker/releases/tag/v44.0.0) for breaking changes.
 
@@ -530,8 +530,8 @@
   This currently does not work on Darwin.
 
 - Ceph has a vulnerability in old generated CephX keys.
-  The project recommends to rotate old keys.
-  This is a manual process, see https://ceph.io/en/news/blog/2026/v20-2-4-v19-2-6-combo-released
+  The project recommends rotating old keys.
+  This is a manual process; see https://ceph.io/en/news/blog/2026/v20-2-4-v19-2-6-combo-released.
 
 - `services.ceph` enabled the generation of Ceph log files at `/var/log/ceph/`.
   They were missing before because Ceph omitted logs when this directory was missing.
@@ -580,7 +580,7 @@
 
 - Setting `config.allowBrokenPredicate` is deprecated in favor of
   using `config.problems.handlers.PackageName.broken = "warn"` (or `=
-  "ignore"`). For more information see [](#sec-allow-broken).
+  "ignore"`). For more information, see [](#sec-allow-broken).
 
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b2f205829009..1deed92ace20 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -83,9 +83,9 @@
 - [dufs](https://github.com/sigoden/dufs), a file server with WebDAV support,
   is available through [services.dufs](#opt-services.dufs.enable).
 
-- [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), setcap wrapper for `btrfs-heatmap` package, a visualizer of how a btrfs filesystem is using the underlying disk space of the block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable)
+- [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), a setcap wrapper for the `btrfs-heatmap` package, which visualizes how a Btrfs filesystem uses the underlying block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable).
 
-- [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
+- [compsize](https://github.com/kilobyte/compsize), a setcap wrapper for the `compsize` package, a CLI utility to inspect compression types and ratios on Btrfs filesystems. Available as [programs.compsize](#opt-programs.compsize.enable).
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
@@ -107,7 +107,7 @@
 
 - [RomM](https://romm.app/), a self-hosted ROM manager and player. Available as [services.romm](#opt-services.romm.enable).
 
-- [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
+- [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable).
 
 - [Renderdoc](https://renderdoc.org/), a graphics debugger for Vulkan, D3D11, D3D12, OpenGL, and OpenGL ES. Available as [programs.renderdoc](#opt-programs.renderdoc.enable).
 
@@ -191,11 +191,11 @@
 
 - [Unpackerr](https://unpackerr.zip), extracts downloads for Radarr, Sonarr, Lidarr, Readarr, and/or a Watch folder. Available as [services.unpackerr](#opt-services.unpackerr.enable).
 
-- [ioquake3](https://ioquake3.org), a open-source port of the 3D action shooter Quake 3 Arena. Available as [programs.ioquake3](#opt-programs.ioquake3.enable).
+- [ioquake3](https://ioquake3.org), an open-source port of the 3D action shooter Quake 3 Arena. Available as [programs.ioquake3](#opt-programs.ioquake3.enable).
 
 - [Greenlight](https://github.com/bigbluebutton/greenlight), an end-user web interface for the virtual classroom software BigBlueButton. Available as [services.greenlight](#opt-services.greenlight.enable).
 
-- [Jellystat](https://github.com/CyferShepard/Jellystat), a free and open source Statistics App for Jellyfin [services.jellystat](#opt-services.jellystat.enable).
+- [Jellystat](https://github.com/CyferShepard/Jellystat), a free and open-source statistics app for Jellyfin. Available as [services.jellystat](#opt-services.jellystat.enable).
 
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
 
@@ -235,7 +235,7 @@
 
 - [xtool](https://xtool.sh), a cross-platform Xcode replacement for building and deploying iOS apps. Available as [programs.xtool](#opt-programs.xtool.enable).
 
-- [Rundeck](https://www.rundeck.com), Self-Service Operations [services.rundeck](#opt-services.rundeck.enable).
+- [Rundeck](https://www.rundeck.com), a self-service operations tool. Available as [services.rundeck](#opt-services.rundeck.enable).
 
 - [yet-another-cloudwatch-exporter](https://github.com/prometheus-community/yet-another-cloudwatch-exporter), a Prometheus exporter for AWS CloudWatch metrics. Available as [services.prometheus.exporters.yace](#opt-services.prometheus.exporters.yace.enable).
 
@@ -354,7 +354,7 @@
 
 - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
 
-- `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable, migrate to `services.forgejo-runner`.
+- `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable. Migrate to `services.forgejo-runner`.
 
 - `security.acme` now uses `lego` 5.x.
   Existing ACME account state is migrated automatically.
@@ -376,15 +376,15 @@
 
 - `podman` has been updated to Podman 6.
   - BoltDB support was dropped. Podman has been automatically migrating to SQLite since 5.8.0 on system reboots.
-  - `iptables` support was dropped, Podman now unconditionally uses its `nftables` backend.
+  - `iptables` support was dropped; Podman now unconditionally uses its `nftables` backend.
     This has the side effect that DNS in custom networks no longer works for rootful containers without a corresponding firewall rule when using the `iptables` or `nftables` firewall backend.
     The `firewalld` backend is not affected.
     `virtualisation.podman.dns` has been introduced to allow DNS traffic configuration.
-    Network interfaces whose name starts with `podman` are allowed by default.
+    Network interfaces whose names start with `podman` are allowed by default.
     If you have custom podman networks with non-default interface names, add them to `virtualisation.podman.dns.interfaces`.
 
   - `netavark` is now the only supported networking backend.
-  - `slirp4netns` is no longer supported for rootless networking, `pasta` is now the default and only available option.
+  - `slirp4netns` is no longer supported for rootless networking; `pasta` is now the default and only available option.
     Existing containers using `slirp4netns` must be migrated using `podman system migrate`.
   - Configuration was rewritten and now follows the [UAPI.6 Configuration Files Specification](https://uapi-group.org/specifications/specs/configuration_files_specification/).
 
@@ -399,12 +399,12 @@
   - See upstream release notes: https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600
 
 - `virtualisation.podman.enable` now sets a default stable path for the init binary used by podman.
-  This prevents containers using `--init` to break between updates.
+  This prevents containers using `--init` from breaking between updates.
   Containers started with `--init` must be recreated to pick up the new path.
 
 - `qt.platformTheme` no longer supports the `gtk2` option as GTK 2 had reached end-of-life and will be removed in Nixpkgs.
 
-- `pkgs.php` now points to PHP 8.5
+- `pkgs.php` now points to PHP 8.5.
 
 - `services.paperless` has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
   - paperless-ngx 3 requires a non-default `PAPERLESS_SECRET_KEY`. The module now generates one automatically, reusing the key from earlier NixOS releases so existing sessions keep working; a key set via `environmentFile` still takes precedence.
@@ -416,7 +416,7 @@
   In case of an intended or necessary downgrade, users are advised to use the [`-allow-downgrade` CLI argument](https://wiki.mozilla.org/Firefox/CommandLineOptions#-allow-downgrade) or `MOZ_ALLOW_DOWNGRADE=1` environment variable to accept the risk of data loss and continue using the profile.
   Users who frequently downgrade Firefox versions can use the `allowDowngrade` override to restore the previous behaviour of setting the environment variable by default.
 
-- `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
+- `services.alps` has been rewritten. See the [upstream repository](https://github.com/migadu/alps) for configuration.
 
 - Nginx no longer includes the third-party `nginx-dav-ext-module` by default. The built-in HTTP DAV module is unchanged.
   If you use a directive from the extension, such as `dav_ext_methods`, add `services.nginx.additionalModules = [ pkgs.nginxModules.dav ];`.
@@ -427,7 +427,7 @@
 
 - `strongSwan` has been updated to 6.1.0. The package is built without IKEv1 support.
 
-- `hime` has been removed, please consider `fcitx5` with input method modules, for examples: `fcitx5-array` or `fcitx5-anthy`.
+- `hime` has been removed. Consider `fcitx5` with an input method module such as `fcitx5-array` or `fcitx5-anthy`.
 
 - `wivrn` has dropped support for PulseAudio in 26.9. WiVRn now only supports audio through PipeWire.
 
@@ -520,7 +520,7 @@
 
 - `services.gitlab.registry` has been modified so that the GitLab container registry runs in the `gitlab-container-registry` system user. This behavior can be modified with the `services.gitlab.registry.user` option.
 
-- `fail2ban` has been updated to 1.1.1, which has a few breaking changes compared to 1.1.0 ([changelog](https://github.com/fail2ban/fail2ban/blob/1.1.1/ChangeLog))
+- `fail2ban` has been updated to 1.1.1, which has a few breaking changes compared to 1.1.0 ([changelog](https://github.com/fail2ban/fail2ban/blob/1.1.1/ChangeLog)).
 
 - `openbao` has been updated to 2.7.0, which no longer includes the `pkcs11`, `alicloudkms`, `awskms`, `azurekeyvault`, `gcpckms` and `ocikms` seals, the LDAP, Kerberos and RADIUS auth methods, or the LDAP secrets engine. The seals are available as plugins in `pkgs.openbaoPlugins` and can be installed with [`services.openbao.plugins`](#opt-services.openbao.plugins). The `withHsm` override argument has been removed.
 
@@ -538,14 +538,14 @@
 
 - `services.timesyncd.extraConfig` has been removed in favor of the structured [](#opt-services.timesyncd.settings.Time) option. Use `services.timesyncd.settings.Time` to set any `timesyncd.conf(5)` option directly. For example, replace `services.timesyncd.extraConfig = "PollIntervalMaxSec=180";` with `services.timesyncd.settings.Time.PollIntervalMaxSec = 180;`.
 
-- `services.firezone.server.provision` has been removed due to it being unmaintanable. Remove all uses of provisioning and use the WebUI to configure firezone.
+- `services.firezone.server.provision` has been removed because it was unmaintainable. Remove all uses of provisioning and use the Web UI to configure Firezone.
 
 - `security.unprivilegedUsernsClone` has been removed. The option controls a sysctl only provided by the removed -hardened kernels. The removal should only affect users running custom hardened kernels.
   Disabling user-namespace is possible by setting `boot.kernel.sysctl."user.max_user_namespaces"` to zero, but not generally advised, as browsers, like firefox and chrome, and many other user tools use namespaces for sandboxing.
 
 - The `services.syncthing` module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. Updating these settings was broken and prone to errors after updates, see [#428808](https://github.com/NixOS/nixpkgs/issues/428808) and [#528889](https://github.com/NixOS/nixpkgs/issues/528889). As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.
 
-- `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
+- `services.plantuml-server.packages.jetty` now supports `jetty_12`; it no longer supports `jetty_11`.
 
 - `services.mtprotoproxy.extraConfig`, `services.mtprotoproxy.adTag`, `services.mtprotoproxy.users` and `services.mtprotoproxy.port` have been removed in favor of [`services.mtprotoproxy.settings`](#opt-services.mtprotoproxy.settings).
 
@@ -595,7 +595,7 @@
 - NetBox was updated to `>= 4.7.0`. Have a look at the breaking changes
   of the [4.6 release](https://github.com/netbox-community/netbox/releases/tag/v4.6.0)
   and the [4.7 release](https://github.com/netbox-community/netbox/releases/tag/v4.7.0),
-  make the required changes to your configuration and database, if needed,
+  and make the required changes to your configuration and database, if needed,
   before you upgrade to NixOS 26.11.
 
 - `services.minio` has been removed because the `minio` package was abandoned upstream and therefore dropped from nixpkgs.
@@ -612,9 +612,9 @@
   - Hydra no longer looks up the programs it runs on `PATH`. Commands run by the `RunCommand` plugin and external plugins only find the packages listed in [services.hydra.pluginPath](#opt-services.hydra.pluginPath) on their `PATH`.
   - [services.hydra.tracker](#opt-services.hydra.tracker) is now written to `hydra.conf`. It previously had no effect, since Hydra stopped reading `HYDRA_TRACKER` in 2022.
 
-- The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
+- The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power management service can be re-enabled by setting `services.power-profiles-daemon.enable = true`.
 
-- Dank Linux has been renamed to [Dux Labs](https://duxlabs.dev) and the suite packages has been updated to `v2.0.0`.
+- Dank Linux has been renamed to [Dux Labs](https://duxlabs.dev) and the suite packages have been updated to `v2.0.0`.
   - The suite packages have been renamed: `dms-shell` to `dux-shell`, `dms-greeter` to `dux-greeter`, `dankcalendar` to `dux-calendar`, `dsearch` to `dux-search`, and `dgop` to `dux-gop`.
   - The NixOS options `programs.dms-shell`, `services.displayManager.dms-greeter`, and `programs.dsearch` have been renamed to `programs.dux-shell`, `services.displayManager.dux-greeter`, and `programs.dux-search`. The old package and option names remain available as deprecated aliases.
   - The `programs.dux-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default Dux Shell environment and can be excluded with `programs.dux-shell.excludePackages`. Networking and calendar backends are now configured separately.
@@ -622,7 +622,7 @@
 
 - `services.porn-vault.settings.persistence.libraryPath` needs to be appended with "/library" for existing users using a non-default value for that option, due to upstream changes.
 
-- `services.porn-vault.settings` may need changes when using non-default options, due to upstream changes. Chack the new default module config for reference.
+- `services.porn-vault.settings` may need changes when using non-default options, due to upstream changes. Check the new default module config for reference.
 
 - Flarum 2 is now available as `pkgs.flarum_2`. Flarum 1 has moved to `pkgs.flarum_1`, and `pkgs.flarum` is now a deprecated alias for it. [`services.flarum.package`](#opt-services.flarum.package) now defaults to:
   - `pkgs.flarum_1` if [`system.stateVersion`](#opt-system.stateVersion) is older than 26.11, so existing installations keep running Flarum 1;
@@ -642,7 +642,7 @@
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
-- The `phpfpm` pool services are much stronger hardened now, most notably:
+- The `phpfpm` pool services are now more strongly hardened, most notably:
     - The number of capabilities the service needs was restricted to the ones phpfpm needs to start a pool. If your application does initialization in a `preStart`-hook of the `phpfpm`-service, this will likely break. Create a dedicated oneshot-unit with the correct permissions instead that starts before `phpfpm`.
     - UMask is 0007, i.e. files are by default no longer world-readable.
     - Allowed syscalls are restricted to [`@system-service`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#id-1.15.2.1.2.8.2).
@@ -716,7 +716,7 @@ The above example can be migrated via the following structured code block:
 ```
 :::
 
-- The new {option}`programs.ssh.hosts` option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via {option}`programs.ssh.extraConfig`. Each block declares an {option}`programs.ssh.hosts.<name>.order`, since `ssh_config` applies the first obtained value for each keyword.
+- The new {option}`programs.ssh.hosts` option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via {option}`programs.ssh.extraConfig`. Each block declares a {option}`programs.ssh.hosts.<name>.order`, since `ssh_config` applies the first obtained value for each keyword.
 
 - `services.openssh` now generates a hybrid post-quantum ML-DSA 44/Ed25519 host key at {file}`/etc/ssh/ssh_host_mldsa44_ed25519_key` by default.
 
@@ -750,7 +750,7 @@ The above example can be migrated via the following structured code block:
 
 - With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
-- `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via `security.polkit.settings.Polkitd.ExpirationSeconds`.
+- `security.run0.persistentAuth` options have been added to support persistent session authentication. The timeout is configurable via `security.polkit.settings.Polkitd.ExpirationSeconds`.
 
 - `services.phpfpm.pools.<name>.phpOptions`, `services.phpfpm.phpOptions` and `services.httpd.phpOptions` are now attribute sets instead of strings.
   Supplying the PHP configuration as strings is still supported for this release but prints a deprecation warning and will be removed in a future release. Please migrate, e.g. `services.phpfpm.pools.<name>.phpOptions = { "date.timezone" = "CET"; };`.
@@ -759,7 +759,7 @@ The above example can be migrated via the following structured code block:
 
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
-- The Wordpress module now supports auto database migrations using wp-cli, which gets triggered after every package version update.
+- The WordPress module now supports automatic database migrations using wp-cli after every package version update.
 
 - PHP 8.2 (`pkgs.php82`) has been removed since it has reached its end of life.
 
@@ -767,7 +767,7 @@ The above example can be migrated via the following structured code block:
 
 - `services.nginx.virtualHosts.<name>.locations.<name>` gained a new `useGrpcErrorPages` option. If enabled, it sets up error pages that are valid gRPC messages. This is useful if you proxy gRPC and want to emit errors from nginx, for example when adding authentication on top.
 
-- `security.polkit.settings` added for RFC42 style configuration of the polkitd daemon.
+- `security.polkit.settings` was added for RFC 42-style configuration of the polkitd daemon.
 
 - `security.polkit` now opens the `polkit-agent-helper@` sandbox for U2F and Yubico devices when `security.pam.services.polkit-1.u2f.enable` or `security.pam.services.polkit-1.yubicoAuth` is set.
   It previously followed the global `security.pam.u2f.enable` and `security.pam.yubico.enable`.
@@ -775,7 +775,7 @@ The above example can be migrated via the following structured code block:
 
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
 
-- `services.i2pd` has been refactored to take [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-compliant `settings`. In order to migrate, you will need to move existing config under `settings` and rename them in accordance with the [upstream config format](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options). In addition, `inTunnels` and `outTunnels` needs to be renamed to `serverTunnels` and `clientTunnels` respectively.
+- `services.i2pd` has been refactored to take [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-compliant `settings`. In order to migrate, you will need to move existing config under `settings` and rename them in accordance with the [upstream config format](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options). In addition, `inTunnels` and `outTunnels` need to be renamed to `serverTunnels` and `clientTunnels` respectively.
 
 - The `programs.fuse` module, which provides the `fusermount3` executable and the `/etc/fuse.conf` config file, is now opt-in. The obligation to enable it has been shifted to its various consumers (e.g. gvfs, flatpak, appimage, sshfs). This can break fuse consumers at runtime, that don't explicitly declare that dependency with a module, e.g the mounting functionality in various backup tools (borg, restic, rclone, ...).
 
@@ -813,7 +813,7 @@ The above example can be migrated via the following structured code block:
 - `programs.kdeconnect` gained an [`openFirewall`](#opt-programs.kdeconnect.openFirewall) option (defaults to `true`, preserving previous behavior), allowing the firewall ports (1714-1764) to be opened independently of installing the package.
 
 - The latest available version of Nextcloud is v35 (available as `pkgs.nextcloud35`). The installation logic is as follows:
-  - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
+  - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**).
   - If `system.stateVersion` is 26.11 or later, `pkgs.nextcloud35` will be installed by default.
   - If `system.stateVersion` is at least 26.05 but older than 26.11, `pkgs.nextcloud33` will be installed by default.
   - `nextcloud32` is EOL and was thus removed.
