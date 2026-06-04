From: "puttaalu" <ashik@inflo.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] fonts-smc: apply nix vet comments and add structuredAttrs flags
Date: Thu, 04 Jun 2026 20:34:19 +0000
Message-ID: <528119.patch.8abcbaefc6ab@nixpkgs.nixlore.dev>
In-Reply-To: <528119@nixpkgs.nixlore.dev>
References: <528119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528119/commits/8abcbaefc6ab8360a66dfd88e9e5852010d9168f
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix      | 1 +
 pkgs/by-name/fo/font-smc-chilanka/package.nix           | 1 +
 pkgs/by-name/fo/font-smc-dyuthi/package.nix             | 1 +
 pkgs/by-name/fo/font-smc-gayathri/package.nix           | 1 +
 pkgs/by-name/fo/font-smc-karumbi/package.nix            | 1 +
 pkgs/by-name/fo/font-smc-keraleeyam/package.nix         | 1 +
 pkgs/by-name/fo/font-smc-malini/package.nix             | 1 +
 pkgs/by-name/fo/font-smc-manjari/package.nix            | 1 +
 pkgs/by-name/fo/font-smc-meera/package.nix              | 1 +
 pkgs/by-name/fo/font-smc-nupuram/package.nix            | 1 +
 pkgs/by-name/fo/font-smc-rachana/package.nix            | 1 +
 pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix | 1 +
 pkgs/by-name/fo/font-smc-suruma/package.nix             | 1 +
 pkgs/by-name/fo/font-smc-uroob/package.nix              | 1 +
 14 files changed, 14 insertions(+)

diff --git a/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix b/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
index 9e1471d1e010..54904309797c 100644
--- a/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
+++ b/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/anjalioldlipi/anjalioldlipi.zip";
diff --git a/pkgs/by-name/fo/font-smc-chilanka/package.nix b/pkgs/by-name/fo/font-smc-chilanka/package.nix
index ac4cd6da2002..8d4393422591 100644
--- a/pkgs/by-name/fo/font-smc-chilanka/package.nix
+++ b/pkgs/by-name/fo/font-smc-chilanka/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/chilanka/chilanka.zip";
diff --git a/pkgs/by-name/fo/font-smc-dyuthi/package.nix b/pkgs/by-name/fo/font-smc-dyuthi/package.nix
index ca58fd00f721..d3cd57b68d32 100644
--- a/pkgs/by-name/fo/font-smc-dyuthi/package.nix
+++ b/pkgs/by-name/fo/font-smc-dyuthi/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/dyuthi/dyuthi.zip";
diff --git a/pkgs/by-name/fo/font-smc-gayathri/package.nix b/pkgs/by-name/fo/font-smc-gayathri/package.nix
index f9c4b7659d2c..89dbf47ba983 100644
--- a/pkgs/by-name/fo/font-smc-gayathri/package.nix
+++ b/pkgs/by-name/fo/font-smc-gayathri/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/gayathri/gayathri.zip";
diff --git a/pkgs/by-name/fo/font-smc-karumbi/package.nix b/pkgs/by-name/fo/font-smc-karumbi/package.nix
index ea83bb4489f6..7fe1a867082b 100644
--- a/pkgs/by-name/fo/font-smc-karumbi/package.nix
+++ b/pkgs/by-name/fo/font-smc-karumbi/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/karumbi/karumbi.zip";
diff --git a/pkgs/by-name/fo/font-smc-keraleeyam/package.nix b/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
index cc71dd7dbfe8..ddf9bc7f0a03 100644
--- a/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
+++ b/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/keraleeyam/keraleeyam.zip";
diff --git a/pkgs/by-name/fo/font-smc-malini/package.nix b/pkgs/by-name/fo/font-smc-malini/package.nix
index ba5514d8b076..dfba2c6f59cc 100644
--- a/pkgs/by-name/fo/font-smc-malini/package.nix
+++ b/pkgs/by-name/fo/font-smc-malini/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/malini/Malini.zip";
diff --git a/pkgs/by-name/fo/font-smc-manjari/package.nix b/pkgs/by-name/fo/font-smc-manjari/package.nix
index 6c05eb89b578..3479933c2e74 100644
--- a/pkgs/by-name/fo/font-smc-manjari/package.nix
+++ b/pkgs/by-name/fo/font-smc-manjari/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/manjari/manjari.zip";
diff --git a/pkgs/by-name/fo/font-smc-meera/package.nix b/pkgs/by-name/fo/font-smc-meera/package.nix
index 50f5bfb56692..6340c3bacd74 100644
--- a/pkgs/by-name/fo/font-smc-meera/package.nix
+++ b/pkgs/by-name/fo/font-smc-meera/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/meera/meera.zip";
diff --git a/pkgs/by-name/fo/font-smc-nupuram/package.nix b/pkgs/by-name/fo/font-smc-nupuram/package.nix
index 49c581127c64..ce9695b1c2e4 100644
--- a/pkgs/by-name/fo/font-smc-nupuram/package.nix
+++ b/pkgs/by-name/fo/font-smc-nupuram/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   srcs = [
     (fetchzip {
diff --git a/pkgs/by-name/fo/font-smc-rachana/package.nix b/pkgs/by-name/fo/font-smc-rachana/package.nix
index 527aa12cdc65..9585710636c5 100644
--- a/pkgs/by-name/fo/font-smc-rachana/package.nix
+++ b/pkgs/by-name/fo/font-smc-rachana/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/rachana/rachana.zip";
diff --git a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
index 061f1d0571ef..23fdfe57b8e2 100644
--- a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
+++ b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/raghumalayalamsans/raghumalayalamsans.zip";
diff --git a/pkgs/by-name/fo/font-smc-suruma/package.nix b/pkgs/by-name/fo/font-smc-suruma/package.nix
index b99fdf798f6e..2cdc0eabc408 100644
--- a/pkgs/by-name/fo/font-smc-suruma/package.nix
+++ b/pkgs/by-name/fo/font-smc-suruma/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/suruma/suruma.zip";
diff --git a/pkgs/by-name/fo/font-smc-uroob/package.nix b/pkgs/by-name/fo/font-smc-uroob/package.nix
index d0c402141350..981c9dd4f921 100644
--- a/pkgs/by-name/fo/font-smc-uroob/package.nix
+++ b/pkgs/by-name/fo/font-smc-uroob/package.nix
@@ -9,6 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "20241013";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/uroob/uroob.zip";
