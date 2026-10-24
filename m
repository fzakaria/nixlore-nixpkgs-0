From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydyf: 0.12.1 -> 0.13.0
Date: Sat, 24 Oct 2026 16:11:00 +0000
Message-ID: <578367.patch.61c9d286ee9b@nixpkgs.nixlore.dev>
In-Reply-To: <578367@nixpkgs.nixlore.dev>
References: <578367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578367/commits/61c9d286ee9bffc12582f58de0a36b79464f9659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydyf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
index 5f7fed5402e8..82d8e0ee5eec 100644
--- a/pkgs/development/python-modules/pydyf/default.nix
+++ b/pkgs/development/python-modules/pydyf/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "pydyf";
-  version = "0.12.1";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+9fnWVQaxyXCnFBmEgA945Mkm5QxDqeK5Eyx0EsiAJU=";
+    hash = "sha256-PBvVNscWHZ9HK4KoqqJ9M1mpBY7BLeFTAtkrNpDa5/U=";
   };
 
   postPatch = ''
