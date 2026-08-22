From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-inform7: fix version
Date: Sat, 22 Aug 2026 23:35:01 +0000
Message-ID: <555545.patch.5abf5eca32b4@nixpkgs.nixlore.dev>
In-Reply-To: <555545@nixpkgs.nixlore.dev>
References: <555545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555545/commits/5abf5eca32b4dbe436f545fee45a62e30112ac58
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-inform7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-inform7/package.nix b/pkgs/by-name/gn/gnome-inform7/package.nix
index 053242e88679..0c6ad70c2cc0 100644
--- a/pkgs/by-name/gn/gnome-inform7/package.nix
+++ b/pkgs/by-name/gn/gnome-inform7/package.nix
@@ -36,7 +36,7 @@ let
   ratify = (
     stdenv.mkDerivation {
       pname = "ratify";
-      version = "unstable-2021-02-21";
+      version = "0-unstable-2021-02-21";
       src = fetchFromGitHub {
         owner = "ptomato";
         repo = "ratify";
@@ -63,7 +63,7 @@ let
   chimara = (
     stdenv.mkDerivation {
       pname = "chimara";
-      version = "unstable-2021-04-06";
+      version = "0.9.1-unstable-2021-04-06";
       src = fetchFromGitHub {
         owner = "chimara";
         repo = "Chimara";
@@ -101,7 +101,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "gnome-inform7";
-  version = "unstable-2021-04-06";
+  version = "6M62-unstable-2021-04-06";
   src = fetchFromGitHub {
     owner = "ptomato";
     repo = "inform7-ide";
