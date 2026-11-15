From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdgenie: 0.99.0-unstable-2026-11-03 -> 0.99.0-unstable-2026-11-05
Date: Sun, 15 Nov 2026 02:10:26 +0000
Message-ID: <588438.patch.254f503e5cae@nixpkgs.nixlore.dev>
In-Reply-To: <588438@nixpkgs.nixlore.dev>
References: <588438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588438/commits/254f503e5cae473487af12d5be8274a1dadd051d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemdgenie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemdgenie/package.nix b/pkgs/by-name/sy/systemdgenie/package.nix
index 8991c5dfbd50..0d198f34b51f 100644
--- a/pkgs/by-name/sy/systemdgenie/package.nix
+++ b/pkgs/by-name/sy/systemdgenie/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "systemdgenie";
-  version = "0.99.0-unstable-2026-11-03";
+  version = "0.99.0-unstable-2026-11-05";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "SystemdGenie";
     owner = "system";
-    rev = "125257e01ba36c46f71247a525fb3a62ebc2e27f";
-    hash = "sha256-2KwQzpVbzLgEvp2IJ4ACqMVjR7eRCj5XFtlFdICB0Nk=";
+    rev = "000d19ed126881c9d853062bf8d7f18d14efed2c";
+    hash = "sha256-7Uf3zvlXn3IkQTMsV/aVSM9NCP/W4zMDQUmeYBrdJr8=";
   };
 
   strictDeps = true;
