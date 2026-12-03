From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trakit: 0.5.0 -> 0.6.0
Date: Thu, 03 Dec 2026 11:36:37 +0000
Message-ID: <597035.patch.fd5cd0273e60@nixpkgs.nixlore.dev>
In-Reply-To: <597035@nixpkgs.nixlore.dev>
References: <597035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597035/commits/fd5cd0273e60a7db1dbb68b9e68ebe1226b32438
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trakit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trakit/default.nix b/pkgs/development/python-modules/trakit/default.nix
index 5b7daf130763..d47ad5be467e 100644
--- a/pkgs/development/python-modules/trakit/default.nix
+++ b/pkgs/development/python-modules/trakit/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trakit";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "trakit";
     tag = finalAttrs.version;
-    hash = "sha256-SNnsUJdqHy5YiOxzAFEfvGbVAfwGikw3XQT9v/j6uYw=";
+    hash = "sha256-mctyfmOGlycnWbPkJQoorAoehqVCxFkb8dTCGCNzehU=";
   };
 
   build-system = [ hatchling ];
