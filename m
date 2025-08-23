From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ficsit-cli: 0.6.0 -> 0.6.1
Date: Sat, 23 Aug 2025 20:37:06 +0000
Message-ID: <436286.patch.d0e4f523f90a@nixpkgs.nixlore.dev>
In-Reply-To: <436286@nixpkgs.nixlore.dev>
References: <436286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436286/commits/d0e4f523f90a145d9c203e6bee96b2dc106c363a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/ficsit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
index 1de0e4d7104f..6ebc44682a92 100644
--- a/pkgs/by-name/fi/ficsit-cli/package.nix
+++ b/pkgs/by-name/fi/ficsit-cli/package.nix
@@ -6,14 +6,14 @@
 }:
 buildGoModule rec {
   pname = "ficsit-cli";
-  version = "0.6.0";
+  version = "0.6.1";
   commit = "5dc8bdbaf6e8d9b1bcd2895e389d9d072d454e15";
 
   src = fetchFromGitHub {
     owner = "satisfactorymodding";
     repo = "ficsit-cli";
     tag = "v${version}";
-    hash = "sha256-Zwidx0war3hos9NEmk9dEzPBgDGdUtWvZb7FIF5OZMA=";
+    hash = "sha256-eQbHGxxI7g543XlV5y1Np8QTUsfAJdbG9sPXKbUmluc=";
   };
 
   ldflags = [
@@ -23,7 +23,7 @@ buildGoModule rec {
 
   doCheck = false; # Tests make an api call, which always fails in the sandbox.
 
-  vendorHash = "sha256-vmA3jvxOLRYj5BmvWMhSEnCTEoe8BLm8lpm2kruIEv4=";
+  vendorHash = "sha256-3YqOwjCuXF48jsGjwv4mHMoGaiPDgxjzZTcrPAtA7I0=";
 
   meta = {
     description = "CLI tool for managing Satisfactory mods";
