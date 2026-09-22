From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iminuit: 2.32.0 -> 2.33.0
Date: Tue, 22 Sep 2026 19:10:01 +0000
Message-ID: <565979.patch.b6adbe452cb6@nixpkgs.nixlore.dev>
In-Reply-To: <565979@nixpkgs.nixlore.dev>
References: <565979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565979/commits/b6adbe452cb61a740a56a251d75c154ce06220d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iminuit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iminuit/default.nix b/pkgs/development/python-modules/iminuit/default.nix
index f0c109c89265..c357a7d5ff1b 100644
--- a/pkgs/development/python-modules/iminuit/default.nix
+++ b/pkgs/development/python-modules/iminuit/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage rec {
   pname = "iminuit";
-  version = "2.32.0";
+  version = "2.33.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-oys00YZllZvnWta9sd2ARZu5RGbGK0VWMcAFaKzN99I=";
+    hash = "sha256-J189qh1PjDNXm5YnbXxftoCnz7b7i+qaQkWhUA1dMos=";
   };
 
   build-system = [
