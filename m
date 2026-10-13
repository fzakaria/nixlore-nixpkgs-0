From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py7zr: 1.1.3 -> 1.1.4
Date: Tue, 13 Oct 2026 12:53:04 +0000
Message-ID: <573591.patch.8bc91c8d9bca@nixpkgs.nixlore.dev>
In-Reply-To: <573591@nixpkgs.nixlore.dev>
References: <573591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573591/commits/8bc91c8d9bca431499e8464de00d8e5b9dd07c9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py7zr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 9e8c075aba85..03a37fa96940 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "py7zr";
-  version = "1.1.3";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miurahr";
     repo = "py7zr";
     tag = "v${version}";
-    hash = "sha256-/sorvv5/kwlY/DtxW33ytHhyrR06p6aNgGW9oH+lpUw=";
+    hash = "sha256-ulyGUekaYhdMv4EucedYUcZ6Z7+BtJyQ5EHRzSO4n5Q=";
   };
 
   build-system = [
