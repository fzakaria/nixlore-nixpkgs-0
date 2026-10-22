From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getmail6: 6.20.01 -> 6.20.02
Date: Thu, 22 Oct 2026 00:14:11 +0000
Message-ID: <577132.patch.380eebbba40d@nixpkgs.nixlore.dev>
In-Reply-To: <577132@nixpkgs.nixlore.dev>
References: <577132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577132/commits/380eebbba40db070e278065a78b168b19d8b9c01
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmail6/getmail6/compare/v6.20.01...v6.20.02

Changelog: https://github.com/getmail6/getmail6/blob/v6.20.02/docs/CHANGELOG
---
 pkgs/by-name/ge/getmail6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index d700b001e59f..45160e516b9c 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "getmail6";
-  version = "6.20.01";
+  version = "6.20.02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getmail6";
     repo = "getmail6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U5/vOpVVuPc1ITn0SCr7bnDFUwSBqFr51dUsyiMbORM=";
+    hash = "sha256-Wr/Hyua9SHVUBN8wSmhIral00AF9UcU7JqlN99WRiRw=";
   };
 
   build-system = with python3.pkgs; [
