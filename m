From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whenever: 0.10.5 -> 0.11.0b0
Date: Mon, 21 Sep 2026 07:53:04 +0000
Message-ID: <565447.patch.3d8ac26ebd9f@nixpkgs.nixlore.dev>
In-Reply-To: <565447@nixpkgs.nixlore.dev>
References: <565447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565447/commits/3d8ac26ebd9f0651482bfe4e76892ca05a34e5a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whenever/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
index 7767a5601904..3662aff5e7e4 100644
--- a/pkgs/development/python-modules/whenever/default.nix
+++ b/pkgs/development/python-modules/whenever/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "whenever";
-  version = "0.10.5";
+  version = "0.11.0b0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ariebovenberg";
     repo = "whenever";
     tag = version;
-    hash = "sha256-axysocowBamYcNZ9IS58SefSltWC8mdO1Ovf65vMxTk=";
+    hash = "sha256-KHoUmQFK9cXPiMrYwMg+307vXe8S7gcrgBn6+AI1/AM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
