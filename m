From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kdePackages.discover: add missing dependency
Date: Sat, 14 Mar 2026 08:36:03 +0000
Message-ID: <499779.patch.7396e74e1efe@nixpkgs.nixlore.dev>
In-Reply-To: <499779@nixpkgs.nixlore.dev>
References: <499779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499779/commits/7396e74e1efe225c2ba8a66ac93b9fca3db95516
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/discover/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/plasma/discover/default.nix b/pkgs/kde/plasma/discover/default.nix
index 89d3df681814..eb35f1140951 100644
--- a/pkgs/kde/plasma/discover/default.nix
+++ b/pkgs/kde/plasma/discover/default.nix
@@ -2,6 +2,7 @@
   mkKdeDerivation,
   qtwebview,
   pkg-config,
+  qcoro,
   discount,
   flatpak,
   fwupd,
@@ -12,6 +13,9 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtwebview
+
+    qcoro
+
     discount
     flatpak
     fwupd
