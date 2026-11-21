From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sigstore: relax sigstore-models
Date: Sat, 21 Nov 2026 00:25:03 +0000
Message-ID: <591095.patch.4a39f7fe4dcb@nixpkgs.nixlore.dev>
In-Reply-To: <591095@nixpkgs.nixlore.dev>
References: <591095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591095/commits/4a39f7fe4dcbaa2267cace3d2196738fe802ffb5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sigstore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index c1bde6218c26..913d6152c0bf 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "rich"
+    "sigstore-models"
     "tuf"
   ];
 
