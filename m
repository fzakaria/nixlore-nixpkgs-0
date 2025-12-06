From: "Daniel Baker" <dan@djacu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.coloraide: add djacu as maintainer
Date: Sat, 06 Dec 2025 20:25:03 +0000
Message-ID: <468520.patch.a539c785d8ec@nixpkgs.nixlore.dev>
In-Reply-To: <468520@nixpkgs.nixlore.dev>
References: <468520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468520/commits/a539c785d8ecc2b0007a6afda1125f3dfb1ec405
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coloraide/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
index bba8d188d903..aeb0cf4f3283 100644
--- a/pkgs/development/python-modules/coloraide/default.nix
+++ b/pkgs/development/python-modules/coloraide/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = [
       lib.maintainers._9999years
+      lib.maintainers.djacu
     ];
   };
 }
