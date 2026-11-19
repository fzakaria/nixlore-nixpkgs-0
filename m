From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metaphlan: 4.2.4 -> 4.3
Date: Thu, 19 Nov 2026 21:55:26 +0000
Message-ID: <590622.patch.b56c96d17b5f@nixpkgs.nixlore.dev>
In-Reply-To: <590622@nixpkgs.nixlore.dev>
References: <590622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590622/commits/b56c96d17b5fefee4a4a7195e9e2a67f92f103f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metaphlan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
index a9df3f30ee9a..ff2232b94d10 100644
--- a/pkgs/by-name/me/metaphlan/package.nix
+++ b/pkgs/by-name/me/metaphlan/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "metaphlan";
-  version = "4.2.4";
+  version = "4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "biobakery";
     repo = "MetaPhlAn";
     tag = finalAttrs.version;
-    hash = "sha256-qvjC6jozhv1dz/9eC9kEU/3OHMystX0020EyzrP71eQ=";
+    hash = "sha256-KUcoJpqPT3aDdFQ9MiID1vlolRfYQCivz2oRFMrbnXE=";
   };
 
   build-system = with python3Packages; [ setuptools ];
