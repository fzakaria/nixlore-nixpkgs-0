From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] python3Packages.z3c-checkversions: update src.pname
Date: Mon, 15 Dec 2025 23:15:41 +0000
Message-ID: <471180.patch.82d60eb75f5a@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/82d60eb75f5a3b54139eb903b4658256adafb5fd
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/z3c-checkversions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/z3c-checkversions/default.nix b/pkgs/development/python-modules/z3c-checkversions/default.nix
index 5ba265990c9d..4ff8a82d6595 100644
--- a/pkgs/development/python-modules/z3c-checkversions/default.nix
+++ b/pkgs/development/python-modules/z3c-checkversions/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit version;
-    pname = "z3c.checkversions";
+    pname = "z3c_checkversions";
     hash = "sha256-VMGSlocgEddBrUT0A4ihtCdhSbirWYe9FmQ0QyOGOEs=";
   };
 
