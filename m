From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/64] python3Packages.asyncarve: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:52 +0000
Message-ID: <502781.patch.558d576d07b7@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/558d576d07b7f0fa8442713b47c6590e5b604876
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncarve/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncarve/default.nix b/pkgs/development/python-modules/asyncarve/default.nix
index 124aa3ba440f..fa8873170f1a 100644
--- a/pkgs/development/python-modules/asyncarve/default.nix
+++ b/pkgs/development/python-modules/asyncarve/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     description = "Simple Arve library";
     homepage = "https://github.com/arvetech/asyncarve";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
