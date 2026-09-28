From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rio-tiler: 9.4.6 -> 9.4.7
Date: Mon, 28 Sep 2026 15:34:21 +0000
Message-ID: <567914.patch.035e827772ca@nixpkgs.nixlore.dev>
In-Reply-To: <567914@nixpkgs.nixlore.dev>
References: <567914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567914/commits/035e827772ca0f6817874ec3eb68fd10547eec7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rio-tiler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index 1bca19e2c318..3b80ed78f1ed 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rio-tiler";
-  version = "9.4.6";
+  version = "9.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cogeotiff";
     repo = "rio-tiler";
     tag = finalAttrs.version;
-    hash = "sha256-h21DLKl2bwjaJihhoD34JzjRJ7II8NWw6npln6LoW8E=";
+    hash = "sha256-Me5RMVB5ZHokrT5tNROZmXhN16f30f+Y0vPvpj5H4zM=";
   };
 
   build-system = [ hatchling ];
