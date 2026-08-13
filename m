From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deltachat2: 1.0.3 -> 2.58.0
Date: Thu, 13 Aug 2026 22:54:56 +0000
Message-ID: <552465.patch.2511338014cd@nixpkgs.nixlore.dev>
In-Reply-To: <552465@nixpkgs.nixlore.dev>
References: <552465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552465/commits/2511338014cda9b57896c1de5fd9a791c23fd6f9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbenitez/deltachat2/compare/1.0.3...2.58.0
---
 pkgs/development/python-modules/deltachat2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deltachat2/default.nix b/pkgs/development/python-modules/deltachat2/default.nix
index 6e274de00476..d8f062bb08ea 100644
--- a/pkgs/development/python-modules/deltachat2/default.nix
+++ b/pkgs/development/python-modules/deltachat2/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "deltachat2";
-  version = "1.0.3";
+  version = "2.58.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adbenitez";
     repo = "deltachat2";
     tag = version;
-    hash = "sha256-L2T1dUv7OCkAg6R5W1ukT/jEcSIkoLUVZmBhYxuPDCE=";
+    hash = "sha256-BpTrReKoPsfKzPtVXygapCwmAf+ou5XBz2yVqgs/Lq4=";
   };
 
   patches = [
