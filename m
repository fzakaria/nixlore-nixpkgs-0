From: "Daniel" <kdanisme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbootxyz-efi: 2.0.88 -> 3.0.0
Date: Sun, 08 Mar 2026 23:28:58 +0000
Message-ID: <498065.patch.7e2d700a4d67@nixpkgs.nixlore.dev>
In-Reply-To: <498065@nixpkgs.nixlore.dev>
References: <498065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498065/commits/7e2d700a4d675af91bf87a88be7f3b83df85a2b9
X-GitHub-Login: KDanisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md       | 2 ++
 pkgs/by-name/ne/netbootxyz-efi/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 65e3d7ae270b..94dc7ff4d0b8 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -213,6 +213,8 @@
 
 - `services.taskchampion-sync-server` module have been added an option `services.taskchampion-sync-server.dynamicUser` to use systemd's DynamicUser feature. This is enabled by default when stateVersion is at least 26.05, and disabled otherwise. If you need this feature, you need to set `services.taskchampion-sync-server.dynamicUser` to `true` and migrate `/var/lib/taskchampion-sync-server` to `/var/lib/private/taskchampion-sync-server`.
 
+- `netbootxyz-efi` has been updated from `2.0.88` to `3.0.0`. Version `3.0.0` includes breaking changes. For more information read the [release notes for 3.0.0](https://github.com/netbootxyz/netboot.xyz/releases/tag/3.0.0).
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ne/netbootxyz-efi/package.nix b/pkgs/by-name/ne/netbootxyz-efi/package.nix
index 28af5219a34e..7279927e4a28 100644
--- a/pkgs/by-name/ne/netbootxyz-efi/package.nix
+++ b/pkgs/by-name/ne/netbootxyz-efi/package.nix
@@ -4,15 +4,15 @@
   fetchurl,
 }:
 let
-  version = "2.0.88";
+  version = "3.0.0";
   platformMap = {
     aarch64-linux = {
       url = "https://github.com/netbootxyz/netboot.xyz/releases/download/${version}/netboot.xyz-arm64.efi";
-      hash = "sha256-AeW92FU65XVJKGPi+A/iz7Jvtb7wKIO3xG3Cx7v4kRg=";
+      hash = "sha256-0i3mKD5t4z3YsvXyNIl0n/4D/pEzoz2meAmqhb+f/9A=";
     };
     x86_64-linux = {
       url = "https://github.com/netbootxyz/netboot.xyz/releases/download/${version}/netboot.xyz.efi";
-      hash = "sha256-ipbZJ0mPCuwzb/TDtXXUBTuWOcSsKGAJ1GEGIgB2G7E=";
+      hash = "sha256-xvxF4mPgzcZO6j616FqozL8ObuMRuqKu87TtiPkHa+0=";
     };
   };
 in
