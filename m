From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] stalwart(-mail): fix rl docs
Date: Mon, 19 Jan 2026 22:15:39 +0000
Message-ID: <481776.patch.9b9ff49cfa6b@nixpkgs.nixlore.dev>
In-Reply-To: <481776@nixpkgs.nixlore.dev>
References: <481776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481776/commits/9b9ff49cfa6bcf3e8bf264c513cd0f5a2c32e011
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* replace references to `stalwart-mail`

Related to: NixOS/nixpkgs#473375
---
 nixos/doc/manual/release-notes/rl-2311.section.md | 6 +++---
 nixos/doc/manual/release-notes/rl-2405.section.md | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index d7fe84cbf70e..37bcd2f7f3e3 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -982,9 +982,9 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   as timings and diagnostics for websites. Available as
   [services.sitespeed-io](#opt-services.sitespeed-io.enable).
 
-- [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP,
-  JMAP). Available as
-  [services.stalwart-mail](#opt-services.stalwart-mail.enable).
+- [stalwart](https://stalw.art), an all-in-one collaboration and email server (SMTP, IMAP,
+  JMAP, CalDAV, CardDAV, WebDAV). Available as
+  [services.stalwart](#opt-services.stalwart.enable).
 
 
 - [tang](https://github.com/latchset/tang), a server for binding data to
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 7f2e0f622c62..1d09531e288e 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -564,7 +564,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
 
 - `spark2014` has been renamed to `gnatprove`. A version of `gnatprove` matching different GNAT versions is available from the different `gnatPackages` sets.
 
-- `stalwart-mail` has been updated to v0.5.3, which includes [breaking changes](https://github.com/stalwartlabs/mail-server/blob/v0.5.3/UPGRADING.md).
+- `stalwart` has been updated to v0.5.3, which includes [breaking changes](https://github.com/stalwartlabs/stalwart/blob/v0.5.3/UPGRADING.md).
 
 - `system.etc.overlay.enable` option was added. If enabled, `/etc` is
   mounted via an overlayfs instead of being created by a custom perl script.
@@ -741,7 +741,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
 
 - `services.soju` now has a wrapper for the `sojuctl` command, pointed at the service config file. It also has the new option `adminSocket.enable`, which creates a unix admin socket at `/run/soju/admin`.
 
-- `services.stalwart-mail` uses the legacy version 0.6.X as default because newer `stalwart-mail` versions require a [manual upgrade process](https://github.com/stalwartlabs/mail-server/blob/main/UPGRADING.md). Change [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package) to `pkgs.stalwart-mail` if you wish to switch to the new version.
+- `services.stalwart` uses the legacy version 0.6.X as default because newer `stalwart` versions require a [manual upgrade process](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md). Change [`services.stalwart.package`](#opt-services.stalwart.package) to `pkgs.stalwart` if you wish to switch to the new version.
 
 - `services.teeworlds` module now has a wealth of configuration options, including a new `package` option.
 
