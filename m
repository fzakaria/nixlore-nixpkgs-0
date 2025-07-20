From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "high-tide: fix stream error"
Date: Sun, 20 Jul 2025 18:51:02 +0000
Message-ID: <426989.patch.6e0618bd04d5@nixpkgs.nixlore.dev>
In-Reply-To: <426989@nixpkgs.nixlore.dev>
References: <426989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426989/commits/6e0618bd04d58dbb4e83d9851f48f2c9681eb2d0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index 3c2a353409eb..3bd740c7a68a 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -14,7 +14,6 @@
   libsecret,
   libportal,
   nix-update-script,
-  glib-networking,
 }:
 
 python313Packages.buildPythonApplication rec {
@@ -43,7 +42,6 @@ python313Packages.buildPythonApplication rec {
       glib-networking
       libadwaita
       libportal
-      glib-networking
     ]
     ++ (with gst_all_1; [
       gstreamer
