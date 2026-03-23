From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.bthomehub5-devicelist: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:37 +0000
Message-ID: <502861.patch.a1f3a6aaaa94@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/a1f3a6aaaa941a1c85fc3c70f8343537e704d97b
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bthomehub5-devicelist/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bthomehub5-devicelist/default.nix b/pkgs/development/python-modules/bthomehub5-devicelist/default.nix
index 2c4b9562c16b..a3915eb1d6f0 100644
--- a/pkgs/development/python-modules/bthomehub5-devicelist/default.nix
+++ b/pkgs/development/python-modules/bthomehub5-devicelist/default.nix
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     description = "Returns a list of devices currently connected to a BT Home Hub 5";
     homepage = "https://github.com/ahobsonsayers/bthomehub5-devicelist";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
