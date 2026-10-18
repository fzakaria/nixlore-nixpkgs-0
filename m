From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uuid-utils: 0.17.0 -> 1.0.0
Date: Sun, 18 Oct 2026 23:27:38 +0000
Message-ID: <575788.patch.3f52983a4080@nixpkgs.nixlore.dev>
In-Reply-To: <575788@nixpkgs.nixlore.dev>
References: <575788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575788/commits/3f52983a4080e377bd77efaa2b5d427434fb0300
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uuid-utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uuid-utils/default.nix b/pkgs/development/python-modules/uuid-utils/default.nix
index e2e0b87c5573..3979e4c47634 100644
--- a/pkgs/development/python-modules/uuid-utils/default.nix
+++ b/pkgs/development/python-modules/uuid-utils/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uuid-utils";
-  version = "0.17.0";
+  version = "1.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,12 +17,12 @@ buildPythonPackage (finalAttrs: {
     owner = "aminalaee";
     repo = "uuid-utils";
     tag = finalAttrs.version;
-    hash = "sha256-AshQOXB6o1CMByRn9um8E2Y4sexyRu4W8H3NelFe1HM=";
+    hash = "sha256-NzipRczC2NSNQm7aA9eVTNP1KToFbXGllyuSi7wlC9o=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-vf6w+oYH3tdxvV5TLSgZOAXlFypCe2swjkw25VWCqB8=";
+    hash = "sha256-khea+XMxNDkWaRVYgRdFQqABVoL3uSpRKMrM7BlE/B4=";
   };
 
   nativeBuildInputs = with rustPlatform; [
