From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.google-auth: relax cachetools constraint
Date: Tue, 05 Aug 2025 02:52:52 +0000
Message-ID: <431074.patch.430531f1a19a@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/430531f1a19aa1aa59286b92bcf8038e41e6b166
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-auth/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index b5677af717a9..e0389c8f8f41 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -64,6 +64,8 @@ buildPythonPackage rec {
     requests = [ requests ];
   };
 
+  pythonRelaxDeps = [ "cachetools" ];
+
   nativeCheckInputs = [
     aioresponses
     flask
