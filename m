From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypng: update src.hash
Date: Sat, 13 Dec 2025 14:10:07 +0000
Message-ID: <470438.patch.0d442d8ed96c@nixpkgs.nixlore.dev>
In-Reply-To: <470438@nixpkgs.nixlore.dev>
References: <470438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470438/commits/0d442d8ed96cf0dcf0684d9fc498b8c6f996938a
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypng/default.nix b/pkgs/development/python-modules/pypng/default.nix
index 7a1f1546ed8a..d618e3266bde 100644
--- a/pkgs/development/python-modules/pypng/default.nix
+++ b/pkgs/development/python-modules/pypng/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "drj11";
     repo = "pypng";
     tag = "pypng-${version}";
-    hash = "sha256-tTnsGCAmHexDWm/T5xpHpcBaQcBEqMfTFaoOAeC+pDs=";
+    hash = "sha256-xNUI3yGfwmaccCxgljIZzgJ6YgNxcuOzCXDE7RFJP2I=";
   };
 
   build-system = [ setuptools ];
