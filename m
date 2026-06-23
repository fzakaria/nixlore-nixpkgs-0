From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-devices-udev-rules: 1.0.0.61-unstable-2026-04-16 -> 1.0.0.61-unstable-2026-06-11
Date: Tue, 23 Jun 2026 01:54:06 +0000
Message-ID: <534439.patch.a7eec0128abe@nixpkgs.nixlore.dev>
In-Reply-To: <534439@nixpkgs.nixlore.dev>
References: <534439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534439/commits/a7eec0128abeb568527b6f55df855bbed1bdc800
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d5d2d913f1c39ae25b28dad083d4c84449d6ee7)
---
 pkgs/by-name/st/steam-devices-udev-rules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steam-devices-udev-rules/package.nix b/pkgs/by-name/st/steam-devices-udev-rules/package.nix
index b84491ff06d7..1528acb4cd4c 100644
--- a/pkgs/by-name/st/steam-devices-udev-rules/package.nix
+++ b/pkgs/by-name/st/steam-devices-udev-rules/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "steam-devices-udev-rules";
-  version = "1.0.0.61-unstable-2026-04-16";
+  version = "1.0.0.61-unstable-2026-06-11";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "steam-devices";
-    rev = "39e7bd00f7a322e5165fd8f416b31d23daf6d385";
-    hash = "sha256-QjFyzSwqwzPz06Wcj7in91tlhaxgw0DydLgsjC+i6Lo=";
+    rev = "bbf6cf03104aed5f73ac2798bdb09dc63ea3adf8";
+    hash = "sha256-22blCo0NpPE39BevFsj/Xtz2K59eyPW1xjhJMXAoR/k=";
   };
 
   nativeBuildInputs = [
