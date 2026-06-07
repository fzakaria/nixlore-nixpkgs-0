From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.typedmonarchmoney: relax monarchmoneycommunity constraint
Date: Sun, 07 Jun 2026 23:14:51 +0000
Message-ID: <529314.patch.894160737ea9@nixpkgs.nixlore.dev>
In-Reply-To: <529314@nixpkgs.nixlore.dev>
References: <529314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529314/commits/894160737ea9824e0eec10886131a6b2b299e9a9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typedmonarchmoney/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/typedmonarchmoney/default.nix b/pkgs/development/python-modules/typedmonarchmoney/default.nix
index 902e3c7b957c..9f69014f4f36 100644
--- a/pkgs/development/python-modules/typedmonarchmoney/default.nix
+++ b/pkgs/development/python-modules/typedmonarchmoney/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [ "monarchmoneycommunity" ];
+
   dependencies = [
     monarchmoneycommunity
     rich
