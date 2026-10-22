From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.embreex: 4.4.0 -> 4.4.0.post1
Date: Thu, 22 Oct 2026 11:48:47 +0000
Message-ID: <577326.patch.078f0c14ed12@nixpkgs.nixlore.dev>
In-Reply-To: <577326@nixpkgs.nixlore.dev>
References: <577326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577326/commits/078f0c14ed127c9fbff3e2400ccbe97f91fb742e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/trimesh/embreex/releases/tag/4.4.0.post1
---
 pkgs/development/python-modules/embreex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/embreex/default.nix b/pkgs/development/python-modules/embreex/default.nix
index 5d76b5a8bbd4..67074aaae350 100644
--- a/pkgs/development/python-modules/embreex/default.nix
+++ b/pkgs/development/python-modules/embreex/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "embreex";
-  version = "4.4.0";
+  version = "4.4.0.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trimesh";
     repo = "embreex";
     tag = version;
-    hash = "sha256-mUPc9CMHsFYb1ELBmj+XXCjYEIW1iV8ZaRCQ40tYS8w=";
+    hash = "sha256-9dq09EdJN5XKy1BdNSGk0ofDfmyqt50mo5i6mtwQtrE=";
   };
 
   build-system = [
