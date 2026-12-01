From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bc-python-hcl2: 0.4.3 -> 0.4.5
Date: Tue, 01 Dec 2026 09:53:51 +0000
Message-ID: <596036.patch.36226a6470b9@nixpkgs.nixlore.dev>
In-Reply-To: <596036@nixpkgs.nixlore.dev>
References: <596036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596036/commits/36226a6470b957c72105fccf198fcbe7b3b841b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bc-python-hcl2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
index 584080585c6e..69b0bfdaea08 100644
--- a/pkgs/development/python-modules/bc-python-hcl2/default.nix
+++ b/pkgs/development/python-modules/bc-python-hcl2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "bc-python-hcl2";
-  version = "0.4.3";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "python-hcl2";
     tag = version;
-    hash = "sha256-Auk5xDLw2UhMzWa7YMKzwUSjhD9s6xHt8RcXMzzL8M0=";
+    hash = "sha256-4cpJHnqJuDOsiGTQjI/H7mx5mFHRPC3cAe6HF8lD4m4=";
   };
 
   build-system = [ setuptools ];
