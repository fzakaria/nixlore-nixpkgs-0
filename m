From: "Pignated" <91336649+Pignated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] ufbt: Make change to how license is listed
Date: Tue, 10 Mar 2026 01:22:19 +0000
Message-ID: <498413.patch.bad215e09e68@nixpkgs.nixlore.dev>
In-Reply-To: <498413@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413/commits/bad215e09e6868df3212cbeab13945a971157005
X-GitHub-Login: Pignated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/uf/ufbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
index b3675ebd4ee0..529d0d1b5563 100644
--- a/pkgs/by-name/uf/ufbt/package.nix
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -105,10 +105,10 @@ python3Packages.buildPythonApplication rec {
     }"
     "--set UFBT_HOME .ufbt_state"
   ];
-  meta = with lib; {
+  meta = {
     description = "Micro Flipper Build Tool";
     homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ pignated ];
     platforms = [
       "x86_64-linux"
