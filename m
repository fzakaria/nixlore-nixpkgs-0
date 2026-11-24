From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-parse: 7.25.0 -> 7.28.0
Date: Tue, 24 Nov 2026 19:17:50 +0000
Message-ID: <592685.patch.7517769d8430@nixpkgs.nixlore.dev>
In-Reply-To: <592685@nixpkgs.nixlore.dev>
References: <592685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592685/commits/7517769d8430ce6d383749b21c95e4640f7f9aaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-parse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 6a45ea3fe6aa..2b3ae35de376 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-parse";
-  version = "7.25.0";
+  version = "7.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-parse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JQxvDfXMifxiO2tlKtp38ymv+5UdSz07IeQnP71C6KY=";
+    hash = "sha256-BE02nBBai7xfqcrfQ9/VDK8apn7pHevs7fHmdJKIHvA=";
   };
 
   postPatch =
