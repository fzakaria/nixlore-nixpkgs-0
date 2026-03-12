From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2026-03-03 -> 0.4.0-unstable-2026-03-11
Date: Thu, 12 Mar 2026 11:07:18 +0000
Message-ID: <499219.patch.36d33cfcb368@nixpkgs.nixlore.dev>
In-Reply-To: <499219@nixpkgs.nixlore.dev>
References: <499219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499219/commits/36d33cfcb368385cb38524542d39397a244dc5e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 3a19a5fb2a25..83656454bfef 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2026-03-03";
+  version = "0.4.0-unstable-2026-03-11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "60f3edae35afe0b9542c8ef2eef047d6d42211ac";
-    hash = "sha256-b2dAb8RjV2X+j13tcCvmq0Nn0Xp5l6GNGPLRC/KMVao=";
+    rev = "74e1075fd884d30837e78fc3212984a508c124a3";
+    hash = "sha256-Z2z2p0It13JFAFQAa4BDICeF4P9JfMneO4fLKioa1yg=";
   };
 
   nativeBuildInputs = [
