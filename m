From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.clip-anytorch: pin setuptools 80
Date: Thu, 09 Jul 2026 09:18:07 +0000
Message-ID: <539889.patch.859bccfe0118@nixpkgs.nixlore.dev>
In-Reply-To: <539889@nixpkgs.nixlore.dev>
References: <539889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539889/commits/859bccfe011800eabafc4019c92088f3f7852226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clip-anytorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clip-anytorch/default.nix b/pkgs/development/python-modules/clip-anytorch/default.nix
index 1eac78e06473..4e27bad11743 100644
--- a/pkgs/development/python-modules/clip-anytorch/default.nix
+++ b/pkgs/development/python-modules/clip-anytorch/default.nix
@@ -6,7 +6,7 @@
   ftfy,
   packaging,
   regex,
-  setuptools,
+  setuptools_80,
   torch,
   torchvision,
   tqdm,
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     })
   ];
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools_80 ];
 
   dependencies = [
     ftfy
