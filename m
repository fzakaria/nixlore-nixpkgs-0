From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf-unstable: 1.8.1-unstable-2025-11-16 -> 1.8.1-unstable-2025-11-30
Date: Tue, 06 Jan 2026 08:40:14 +0000
Message-ID: <477383.patch.20a53b265b22@nixpkgs.nixlore.dev>
In-Reply-To: <477383@nixpkgs.nixlore.dev>
References: <477383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477383/commits/20a53b265b22c3eb267cc2e9a043aa05c2f9f13f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4dda1c1c4f9e79279bdc4f1b42fa46883dba305)
---
 pkgs/by-name/di/direwolf-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index 03a9887f25b6..e13ad6262ad4 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -12,13 +12,13 @@
   inherit hamlibSupport gpsdSupport extraScripts;
 }).overrideAttrs
   (oldAttrs: {
-    version = "1.8.1-unstable-2025-11-16";
+    version = "1.8.1-unstable-2025-11-30";
 
     src = fetchFromGitHub {
       owner = "wb2osz";
       repo = "direwolf";
-      rev = "694c95485b21c1c22bc4682703771dec4d7a374b";
-      hash = "sha256-O2ycOQx4EVwdYGC9LTBlxheMFZp0ddHquSUwVsB5fco=";
+      rev = "c8319fcc7b7d8311ed7b42537ec82650ec48275b";
+      hash = "sha256-yl6aogu9BsHEiUUdd+k031QoWQxTxGa/+qcNTF92J1s=";
     };
 
     # drop upstreamed cmake-4 patch
