From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyngrok: 9.1.4 -> 9.1.5
Date: Wed, 09 Dec 2026 22:32:42 +0000
Message-ID: <600059.patch.d5fb9643c1a2@nixpkgs.nixlore.dev>
In-Reply-To: <600059@nixpkgs.nixlore.dev>
References: <600059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600059/commits/d5fb9643c1a2c3b614f3527c201a1441efea23e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyngrok/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyngrok/default.nix b/pkgs/development/python-modules/pyngrok/default.nix
index c8eb83c10d5b..806cfdb7ef6c 100644
--- a/pkgs/development/python-modules/pyngrok/default.nix
+++ b/pkgs/development/python-modules/pyngrok/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyngrok";
-  version = "9.1.4";
+  version = "9.1.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-G+RWzWEY/lqLvOmiN7wXqB2PIM+nc0pbHbY6HcS38qs=";
+    hash = "sha256-SRnxW7c2MKfVY3wMUMoNKnkAkS0hFs981aRGoeQqSoc=";
   };
 
   build-system = [ setuptools ];
