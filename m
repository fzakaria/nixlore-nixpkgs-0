From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ansicolors: add meta.changelog
Date: Thu, 04 Jun 2026 12:25:27 +0000
Message-ID: <527949.patch.230cf07ea28b@nixpkgs.nixlore.dev>
In-Reply-To: <527949@nixpkgs.nixlore.dev>
References: <527949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527949/commits/230cf07ea28b63e3f77311488466da2d093e4642
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansicolors/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ansicolors/default.nix b/pkgs/development/python-modules/ansicolors/default.nix
index 335f6e6fe4a4..fa377f8b3d35 100644
--- a/pkgs/development/python-modules/ansicolors/default.nix
+++ b/pkgs/development/python-modules/ansicolors/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/verigak/colors/";
+    changelog = "https://pypi.org/project/ansicolors/${finalAttrs.version}/";
     description = "ANSI colors for Python";
     license = lib.licenses.isc;
     maintainers = [ ];
