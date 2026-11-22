From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.karton-classifier: relax karton-core
Date: Sun, 22 Nov 2026 09:35:04 +0000
Message-ID: <591666.patch.32bd6532f0f2@nixpkgs.nixlore.dev>
In-Reply-To: <591666@nixpkgs.nixlore.dev>
References: <591666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591666/commits/32bd6532f0f27bce0e1c1b57dbcb311d168602c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/karton-classifier/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/karton-classifier/default.nix b/pkgs/development/python-modules/karton-classifier/default.nix
index 1c5e69f57d51..5d76bc212c13 100644
--- a/pkgs/development/python-modules/karton-classifier/default.nix
+++ b/pkgs/development/python-modules/karton-classifier/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "chardet"
+    "karton-core"
     "python-magic"
   ];
 
