From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lzfse: 0.4.2 -> 0.4.2.post1
Date: Tue, 20 Oct 2026 07:12:35 +0000
Message-ID: <576265.patch.3aac5abc8aa9@nixpkgs.nixlore.dev>
In-Reply-To: <576265@nixpkgs.nixlore.dev>
References: <576265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576265/commits/3aac5abc8aa9f89d1f7bcd105fc0fb724dcda52a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lzfse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lzfse/default.nix b/pkgs/development/python-modules/lzfse/default.nix
index 005f21d591e3..b75b63a57535 100644
--- a/pkgs/development/python-modules/lzfse/default.nix
+++ b/pkgs/development/python-modules/lzfse/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "lzfse";
-  version = "0.4.2";
+  version = "0.4.2.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     repo = "lzfse";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-ER+Hr/WrGCB0uYwsSgB4U8sCPeZ4JlOHoeb5YEGUFFM=";
+    hash = "sha256-gJKO7Qtt/PhaIaSgrGYwXrOd4AjR89gi3cIV/95a4D8=";
   };
 
   build-system = [ setuptools ];
