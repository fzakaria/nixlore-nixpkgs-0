From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tubeup: 2025.5.11 -> 2026.5.8
Date: Tue, 24 Feb 2026 23:21:36 +0000
Message-ID: <493839.patch.df664420d9f2@nixpkgs.nixlore.dev>
In-Reply-To: <493839@nixpkgs.nixlore.dev>
References: <493839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493839/commits/df664420d9f298dc8930ef63934932b22c94351a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tubeup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tubeup/default.nix b/pkgs/development/python-modules/tubeup/default.nix
index e53474418e18..60ef8a7af215 100644
--- a/pkgs/development/python-modules/tubeup/default.nix
+++ b/pkgs/development/python-modules/tubeup/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tubeup";
-  version = "2025.5.11";
+  version = "2026.5.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-LZ/kNtw5Tw3PtqQp4Dq2qOeXgofID5upFvpLMXUIuiM=";
+    hash = "sha256-THVCOkKUk73a947eADGUeTiz6zVDWEfuZZe0mkvnatc=";
   };
 
   build-system = [ setuptools ];
