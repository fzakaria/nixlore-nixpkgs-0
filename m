From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.compit-inext-api: add changelog to meta
Date: Sat, 24 Jan 2026 08:42:28 +0000
Message-ID: <483298.patch.d1231dce4da2@nixpkgs.nixlore.dev>
In-Reply-To: <483298@nixpkgs.nixlore.dev>
References: <483298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483298/commits/d1231dce4da2697ab77d3cce0a4adca92da7b2ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/compit-inext-api/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/compit-inext-api/default.nix b/pkgs/development/python-modules/compit-inext-api/default.nix
index df4447dda815..cf490fa619f2 100644
--- a/pkgs/development/python-modules/compit-inext-api/default.nix
+++ b/pkgs/development/python-modules/compit-inext-api/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python client for the Compit iNext API";
     homepage = "https://github.com/Przemko92/compit-inext-api";
+    changelog = "https://github.com/Przemko92/compit-inext-api/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.dotlambda ];
   };
