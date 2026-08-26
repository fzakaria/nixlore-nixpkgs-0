From: "KintaraVault" <246695982+KintaraVault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yandex-music: note breaking change in release notes
Date: Wed, 26 Aug 2026 00:25:13 +0000
Message-ID: <556576.patch.cd6447e4ec2a@nixpkgs.nixlore.dev>
In-Reply-To: <556576@nixpkgs.nixlore.dev>
References: <556576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556576/commits/cd6447e4ec2a65847431b1606a2bb2760fac64dc
X-GitHub-Login: KintaraVault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ox-alpha
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index deb30bbdc45c..32ece06c66f9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -118,6 +118,12 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `yandex-music` has been switched to the official Linux client instead of a repack of the Windows build.
+  The repack-specific package options (`trayEnabled`, `trayStyle`, `trayAlways`, `devTools`,
+  `vibeAnimationMaxFps`, `customTitleBar`, `electronArguments`) were removed: the official client
+  configures tray and title bar natively. The profile directory changed from `~/.config/yandex-music`
+  to `~/.config/YandexMusic`, so re-login is required.
+
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
