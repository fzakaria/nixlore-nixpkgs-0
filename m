From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libzfs: 2.4.1-4 -> 2.4.2-2
Date: Thu, 10 Dec 2026 18:15:53 +0000
Message-ID: <600448.patch.55ea1ed3b0e4@nixpkgs.nixlore.dev>
In-Reply-To: <600448@nixpkgs.nixlore.dev>
References: <600448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600448/commits/55ea1ed3b0e4a51c9426a651e98697970f402c27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libzfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libzfs/default.nix b/pkgs/development/python-modules/libzfs/default.nix
index 4bafbc292e8f..4786339516a4 100644
--- a/pkgs/development/python-modules/libzfs/default.nix
+++ b/pkgs/development/python-modules/libzfs/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "libzfs";
-  version = "2.4.1-4";
+  version = "2.4.2-2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "45Drives";
     repo = "python3-libzfs";
     rev = "v${version}";
-    hash = "sha256-0VSjCwGuo2khGKs7eTRhqpZBiFWGSwyRRyLPew4jAt8=";
+    hash = "sha256-QDSdmeEcQbWmpXbq2y9gQE8puUPyqm6mcLmDHQaAhuA=";
   };
 
   # Remove some leftover uses of `long`, which does not exist in Python 3
