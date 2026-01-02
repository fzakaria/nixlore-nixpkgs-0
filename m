From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix missing "v" in meta.changelog URL
Date: Fri, 02 Jan 2026 14:31:50 +0000
Message-ID: <476246.patch.7db294fd4cca@nixpkgs.nixlore.dev>
In-Reply-To: <476246@nixpkgs.nixlore.dev>
References: <476246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476246/commits/7db294fd4cca0b2da20eaf0fd5b3e3f305aad44c
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a missing "v" in the meta.changelog URL for packages that
use finalAttrs.
Previously the URLs lead to a 404 page.
---
 pkgs/by-name/co/coordgenlibs/package.nix               | 2 +-
 pkgs/by-name/co/cowsql/package.nix                     | 2 +-
 pkgs/by-name/ef/efficient-compression-tool/package.nix | 2 +-
 pkgs/by-name/gd/gdb-dashboard/package.nix              | 2 +-
 pkgs/by-name/is/ispc/package.nix                       | 2 +-
 pkgs/by-name/lu/luastatus/package.nix                  | 2 +-
 pkgs/by-name/sp/spedread/package.nix                   | 2 +-
 pkgs/by-name/sy/systemd-netlogd/package.nix            | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/coordgenlibs/package.nix b/pkgs/by-name/co/coordgenlibs/package.nix
index be43103068bb..e08f7cc9a3fc 100644
--- a/pkgs/by-name/co/coordgenlibs/package.nix
+++ b/pkgs/by-name/co/coordgenlibs/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Schrodinger-developed 2D Coordinate Generation";
     homepage = "https://github.com/schrodinger/coordgenlibs";
-    changelog = "https://github.com/schrodinger/coordgenlibs/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/schrodinger/coordgenlibs/releases/tag/v${finalAttrs.version}";
     maintainers = [ lib.maintainers.rmcgibbo ];
     license = lib.licenses.bsd3;
   };
diff --git a/pkgs/by-name/co/cowsql/package.nix b/pkgs/by-name/co/cowsql/package.nix
index 6cc820c52ca7..d672b987265c 100644
--- a/pkgs/by-name/co/cowsql/package.nix
+++ b/pkgs/by-name/co/cowsql/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/cowsql/cowsql/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cowsql/cowsql/releases/tag/v${finalAttrs.version}";
     description = "Embeddable, replicated and fault tolerant SQL engine";
     homepage = "https://github.com/cowsql/cowsql";
     license = lib.licenses.lgpl3Only;
diff --git a/pkgs/by-name/ef/efficient-compression-tool/package.nix b/pkgs/by-name/ef/efficient-compression-tool/package.nix
index 659fceca90f7..10da59dc6f3b 100644
--- a/pkgs/by-name/ef/efficient-compression-tool/package.nix
+++ b/pkgs/by-name/ef/efficient-compression-tool/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast and effective C++ file optimizer";
     homepage = "https://github.com/fhanau/Efficient-Compression-Tool";
-    changelog = "https://github.com/fhanau/Efficient-Compression-Tool/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/fhanau/Efficient-Compression-Tool/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       jwillikers
diff --git a/pkgs/by-name/gd/gdb-dashboard/package.nix b/pkgs/by-name/gd/gdb-dashboard/package.nix
index 95be3cda0310..5aaf4218fecc 100644
--- a/pkgs/by-name/gd/gdb-dashboard/package.nix
+++ b/pkgs/by-name/gd/gdb-dashboard/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Modular visual interface for GDB in Python";
     homepage = "https://github.com/cyrus-and/gdb-dashboard";
     downloadPage = "https://github.com/cyrus-and/gdb-dashboard";
-    changelog = "https://github.com/cyrus-and/gdb-dashboard/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cyrus-and/gdb-dashboard/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index 3ea8c890954e..0a2214e746ca 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Intel 'Single Program, Multiple Data' Compiler, a vectorised language";
     homepage = "https://ispc.github.io/";
-    changelog = "https://github.com/ispc/ispc/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/ispc/ispc/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       thoughtpolice
diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
index 7fad58679daf..c38a269f0121 100644
--- a/pkgs/by-name/lu/luastatus/package.nix
+++ b/pkgs/by-name/lu/luastatus/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Universal status bar content generator";
     homepage = "https://github.com/shdown/luastatus";
-    changelog = "https://github.com/shdown/luastatus/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/shdown/luastatus/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ kashw2 ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sp/spedread/package.nix b/pkgs/by-name/sp/spedread/package.nix
index e0f079ddd27c..8bed4c0a1e80 100644
--- a/pkgs/by-name/sp/spedread/package.nix
+++ b/pkgs/by-name/sp/spedread/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Rapid word display tool for improved reading focus and reduced eye movement";
     homepage = "https://github.com/Darazaki/Spedread";
-    changelog = "https://github.com/Darazaki/Spedread/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/Darazaki/Spedread/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ thtrf ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sy/systemd-netlogd/package.nix b/pkgs/by-name/sy/systemd-netlogd/package.nix
index 8c2ae7f72433..4f54345f0d52 100644
--- a/pkgs/by-name/sy/systemd-netlogd/package.nix
+++ b/pkgs/by-name/sy/systemd-netlogd/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Forwards messages from the journal to other hosts over the network";
     homepage = "https://github.com/systemd/systemd-netlogd";
-    changelog = "https://github.com/systemd/systemd-netlogd/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/systemd/systemd-netlogd/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "systemd-netlogd";
