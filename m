From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.pynitrokey: 0.15.0 -> 0.15.1
Date: Thu, 10 Dec 2026 17:37:25 +0000
Message-ID: <600436.patch.a3e5e9877f99@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/a3e5e9877f99e4aa606a58df25f0bf66c4e49e99
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynitrokey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index f307985aad2e..2ba1d0a236d1 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -25,7 +25,7 @@
 
 let
   pname = "pynitrokey";
-  version = "0.15.0";
+  version = "0.15.1";
   mainProgram = "nitropy";
 in
 
@@ -35,7 +35,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mjglOjjCLPZGBkBqpfcbSsxbrniwf81OEKFYWed5EWI=";
+    hash = "sha256-AFzpLi0LkUgb2jbyBXFgVu7atUkKLPtld+GesepVWPc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
