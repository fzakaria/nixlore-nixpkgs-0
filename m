From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lasuite-meet: 1.35.0 -> 1.36.3
Date: Sat, 24 Oct 2026 08:08:02 +0000
Message-ID: <578200.patch.dfe0f1a35720@nixpkgs.nixlore.dev>
In-Reply-To: <578200@nixpkgs.nixlore.dev>
References: <578200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578200/commits/dfe0f1a357202d7db80439de8f982d1b1566ac2d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-meet/frontend.nix | 2 +-
 pkgs/by-name/la/lasuite-meet/mail.nix     | 2 +-
 pkgs/by-name/la/lasuite-meet/package.nix  | 5 +++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-meet/frontend.nix b/pkgs/by-name/la/lasuite-meet/frontend.nix
index b393a6045c8b..92d57fe3a920 100644
--- a/pkgs/by-name/la/lasuite-meet/frontend.nix
+++ b/pkgs/by-name/la/lasuite-meet/frontend.nix
@@ -17,7 +17,7 @@ buildNpmPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-3O8QNXj3NG0vb7JmudnNzsqZmerMRyPsmz4b6TQBmtM=";
+    hash = "sha256-xxIH3Ppknj6mEUEvAHAxaihon0sUx5Z1AxpqrOJMs3A=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/mail.nix b/pkgs/by-name/la/lasuite-meet/mail.nix
index 7ab785a355b5..4cd1a92be272 100644
--- a/pkgs/by-name/la/lasuite-meet/mail.nix
+++ b/pkgs/by-name/la/lasuite-meet/mail.nix
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
     pname = "${finalAttrs.pname}-npm-deps";
     inherit version src;
     inherit (finalAttrs) sourceRoot;
-    hash = "sha256-I4asJqWdm+HgkwB/dynBfmHStM+ElgHUoh/pq/vrfTI=";
+    hash = "sha256-RWh8DW9wcgjGVVfYb7dvyDcV/PNiUBgcOqxQG6bdtQQ=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index c6ae411e0c61..1b37c2cfb8f9 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -6,13 +6,13 @@
   python3,
 }:
 let
-  version = "1.35.0";
+  version = "1.36.3";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-kH6A5tyrUuraJ+Ckn8U0k6UvSSE5kBULMWIPlOwiIs4=";
+    hash = "sha256-lBo+fNusOI0mIBGQmjZ+s2JmEOIIie+khtMGBuoTxPM=";
   };
 
   meta = {
@@ -88,6 +88,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       june-analytics-python
       livekit-api
       markdown
+      menshen-client
       mozilla-django-oidc
       nested-multipart-parser
       phonenumbers
