From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: clean up dependencies
Date: Thu, 10 Dec 2026 20:28:30 +0000
Message-ID: <600486.patch.fe9044607152@nixpkgs.nixlore.dev>
In-Reply-To: <600486@nixpkgs.nixlore.dev>
References: <600486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600486/commits/fe90446071521683fab6c185ef437ae116384870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-web/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index c9f21736cc63..38de4cb7665a 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -44,7 +44,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     apscheduler
     babel
-    bleach
     chardet
     cryptography
     flask
@@ -53,7 +52,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     flask-limiter
     flask-principal
     flask-wtf
-    iso-639
     lxml
     netifaces-plus
     nh3
