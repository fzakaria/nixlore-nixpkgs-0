From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whirlpool-sixth-sense: enable support for darwin
Date: Sat, 24 Oct 2026 22:31:24 +0000
Message-ID: <578546.patch.789e70be3d1b@nixpkgs.nixlore.dev>
In-Reply-To: <578546@nixpkgs.nixlore.dev>
References: <578546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578546/commits/789e70be3d1bd63e29b8256704b28da1120f394f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whirlpool-sixth-sense/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
index c49be95fee19..23a4dfaea958 100644
--- a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
+++ b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "whirlpool" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python library for Whirlpool 6th Sense appliances";
     homepage = "https://github.com/abmantis/whirlpool-sixth-sense/";
