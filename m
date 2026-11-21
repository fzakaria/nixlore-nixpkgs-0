From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.tidalapi: relax python-dateutil constraint
Date: Sat, 21 Nov 2026 22:09:26 +0000
Message-ID: <591501.patch.f8be3ecab3a0@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/f8be3ecab3a002cde57073ca84c398c6c9ffc591
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tidalapi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 16f5e06b7c0f..4fbd4241b9a4 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage rec {
     pyaes
   ];
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   doCheck = false; # tests require internet access
 
   pythonImportsCheck = [
