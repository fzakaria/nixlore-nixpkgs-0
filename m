From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uammd: 3.1.0 -> 3.1.1
Date: Tue, 27 Oct 2026 15:43:35 +0000
Message-ID: <579689.patch.cda23711ca84@nixpkgs.nixlore.dev>
In-Reply-To: <579689@nixpkgs.nixlore.dev>
References: <579689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579689/commits/cda23711ca841c085896f6b2240e537a764f062d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RaulPPelaez/UAMMD/compare/v3.1.0...v3.1.1

Changelog: https://github.com/RaulPPelaez/UAMMD/blob/v3.1.1/CHANGELOG.txt
---
 pkgs/by-name/ua/uammd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ua/uammd/package.nix b/pkgs/by-name/ua/uammd/package.nix
index 0f73a8f1d5ed..7a15c668dcba 100644
--- a/pkgs/by-name/ua/uammd/package.nix
+++ b/pkgs/by-name/ua/uammd/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uammd";
-  version = "3.1.0";
+  version = "3.1.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "UAMMD";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-TgGtjERxor/82ueWbl4zW712MyoI7N7f6qloJg+mXRM=";
+    hash = "sha256-ua85pcT9kpaZYp3IDO6aGwcigRYTxgzMDWClczCcclY=";
   };
 
   nativeBuildInputs = [
