From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diopser: fix version
Date: Wed, 29 Jul 2026 02:16:46 +0000
Message-ID: <546922.patch.b107850d50d2@nixpkgs.nixlore.dev>
In-Reply-To: <546922@nixpkgs.nixlore.dev>
References: <546922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546922/commits/b107850d50d2d1c2c949ebeeec41fd1f353cfb17
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diopser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
index e0c5342b1fdf..50c18b102e95 100644
--- a/pkgs/by-name/di/diopser/package.nix
+++ b/pkgs/by-name/di/diopser/package.nix
@@ -29,7 +29,7 @@ let
   };
 
   juce = {
-    version = "unstable-2021-04-07";
+    version = "6.0.8-unstable-2021-04-08";
     src = fetchFromGitHub {
       owner = "juce-framework";
       repo = "JUCE";
@@ -41,7 +41,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "diopser";
-  version = "unstable-2021-5-13";
+  version = "0-unstable-2021-04-13";
 
   src = fetchFromGitHub {
     owner = "robbert-vdh";
