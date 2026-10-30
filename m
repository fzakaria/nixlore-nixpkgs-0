From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] buffybox: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:51 +0000
Message-ID: <580913.patch.d6f227b76e85@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/d6f227b76e8583d51892a37327814b2096c1b1e9
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buffybox/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/buffybox/package.nix b/pkgs/by-name/bu/buffybox/package.nix
index cf976c7968c5..5da80e2e466f 100644
--- a/pkgs/by-name/bu/buffybox/package.nix
+++ b/pkgs/by-name/bu/buffybox/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.5.1";
 
   src = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
-    owner = "postmarketOS";
+    domain = "gitlab.nura.eco";
+    owner = "nura";
     repo = "buffybox";
     fetchSubmodules = true; # to use its vendored lvgl
     tag = finalAttrs.version;
@@ -36,12 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
       There's a close to zero chance that anyone with a 32-bit machine will be using BuffyBox.
       In the case that it happens, I expect no complaints whatsoever.
 
-      https://gitlab.postmarketos.org/postmarketOS/buffybox/-/merge_requests/87
+      https://gitlab.nura.eco/nura/buffybox/-/merge_requests/87
     */
 
     (fetchpatch {
       name = "fix-32-bit-build";
-      url = "https://gitlab.postmarketos.org/postmarketOS/buffybox/-/merge_requests/87.patch";
+      url = "https://gitlab.nura.eco/nura/buffybox/-/merge_requests/87.patch";
       hash = "sha256-GUk+YrG07hL+0w70qvymPzHGTmUXdfzG4Cy35gg/Asw=";
     })
   ];
@@ -72,8 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Suite of graphical applications for the terminal";
-    homepage = "https://gitlab.postmarketos.org/postmarketOS/buffybox";
-    changelog = "https://gitlab.postmarketos.org/postmarketOS/buffybox/-/blob/main/CHANGELOG.md";
+    homepage = "https://gitlab.nura.eco/nura/buffybox";
+    changelog = "https://gitlab.nura.eco/nura/buffybox/-/blob/main/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ colinsane ];
     platforms = lib.platforms.linux;
