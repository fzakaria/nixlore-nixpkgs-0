From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtkit: replace systemd dependency with systemdLibs
Date: Fri, 05 Jun 2026 20:59:40 +0000
Message-ID: <528577.patch.492b25bbaa0b@nixpkgs.nixlore.dev>
In-Reply-To: <528577@nixpkgs.nixlore.dev>
References: <528577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528577/commits/492b25bbaa0b1712261451969b2b6a58130b970b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
index 4d3b47ce87d8..11ecf56af993 100644
--- a/pkgs/by-name/rt/rtkit/package.nix
+++ b/pkgs/by-name/rt/rtkit/package.nix
@@ -9,7 +9,7 @@
   dbus,
   libcap,
   polkit,
-  systemd,
+  systemdLibs,
   fetchpatch,
   nix-update-script,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libcap
     polkit
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
