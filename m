From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.packvers: update changelog url
Date: Wed, 18 Mar 2026 00:34:39 +0000
Message-ID: <500871.patch.dd7dd5305c6c@nixpkgs.nixlore.dev>
In-Reply-To: <500871@nixpkgs.nixlore.dev>
References: <500871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500871/commits/dd7dd5305c6c5065a468c65ca49b0f44cc2be055
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/packvers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/packvers/default.nix b/pkgs/development/python-modules/packvers/default.nix
index e8a3d2ed6f61..9449f364ce56 100644
--- a/pkgs/development/python-modules/packvers/default.nix
+++ b/pkgs/development/python-modules/packvers/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Module for version handling of modules";
     homepage = "https://github.com/aboutcode-org/packvers";
-    changelog = "https://github.com/nexB/packvers/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/aboutcode-org/packvers/blob/${src.tag}/CHANGELOG.rst";
     license = with lib.licenses; [
       asl20 # and
       bsd2
