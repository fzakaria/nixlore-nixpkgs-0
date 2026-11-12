From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-parse: 7.24.2 -> 7.25.0
Date: Thu, 12 Nov 2026 08:48:09 +0000
Message-ID: <587068.patch.652b8d058953@nixpkgs.nixlore.dev>
In-Reply-To: <587068@nixpkgs.nixlore.dev>
References: <587068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587068/commits/652b8d05895354c8dcf2e6da841900c273c2e4ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-parse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 5f1c4b9a15f8..6a45ea3fe6aa 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-parse";
-  version = "7.24.2";
+  version = "7.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-parse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuPK41aFj285MEKeEoH64vjocv8baILXucx0ugb0EHA=";
+    hash = "sha256-JQxvDfXMifxiO2tlKtp38ymv+5UdSz07IeQnP71C6KY=";
   };
 
   postPatch =
