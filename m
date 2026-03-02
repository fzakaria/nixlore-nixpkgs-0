From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dissect-apfs: 1.0.1 -> 1.1
Date: Mon, 02 Mar 2026 18:59:22 +0000
Message-ID: <495912.patch.aaa9dadd4805@nixpkgs.nixlore.dev>
In-Reply-To: <495912@nixpkgs.nixlore.dev>
References: <495912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495912/commits/aaa9dadd4805dc8368fad183ebde48151e94cbbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-apfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-apfs/default.nix b/pkgs/development/python-modules/dissect-apfs/default.nix
index 0f1499511875..ced0a981e743 100644
--- a/pkgs/development/python-modules/dissect-apfs/default.nix
+++ b/pkgs/development/python-modules/dissect-apfs/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-apfs";
-  version = "1.0.1";
+  version = "1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.apfs";
     tag = version;
-    hash = "sha256-w8R8hoj3pqP0cKCd2S8jz8IRwxRp6eVN0xb0/6E2aKw=";
+    hash = "sha256-DCLaDXLE3WkWUNOhZpROaTxMrSF+of30G8D2ZXivJEg=";
   };
 
   build-system = [
