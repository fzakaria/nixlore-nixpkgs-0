From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.openrouterservice: 2.3.3 -> 10.0.1
Date: Sat, 26 Sep 2026 08:12:04 +0000
Message-ID: <567084.patch.f4bff1659a69@nixpkgs.nixlore.dev>
In-Reply-To: <567084@nixpkgs.nixlore.dev>
References: <567084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567084/commits/f4bff1659a6951beb05841c110235d2e8592c732
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openrouteservice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openrouteservice/default.nix b/pkgs/development/python-modules/openrouteservice/default.nix
index fd4ebb3b805b..70db250a6069 100644
--- a/pkgs/development/python-modules/openrouteservice/default.nix
+++ b/pkgs/development/python-modules/openrouteservice/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "openrouteservice";
-  version = "2.3.3";
+  version = "10.0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
