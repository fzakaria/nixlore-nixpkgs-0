From: "Rina" <r1n4@r1n4.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: 2026.6 -> 2026.7
Date: Fri, 29 May 2026 13:11:27 +0000
Message-ID: <525571.patch.fbe90a598d77@nixpkgs.nixlore.dev>
In-Reply-To: <525571@nixpkgs.nixlore.dev>
References: <525571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525571/commits/fbe90a598d77a022e6b78b5651b6ef7ba58e2981
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halloy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index bf5a7d8a54e9..927927ab0bb8 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -21,16 +21,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "halloy";
-  version = "2026.6";
+  version = "2026.7";
 
   src = fetchFromGitHub {
     owner = "squidowl";
     repo = "halloy";
     tag = finalAttrs.version;
-    hash = "sha256-5lgsZnjoajYQi7y+ZWhNSc2x9IpxkGEEDTnQC8NJaP4=";
+    hash = "sha256-kmz5m8k0vdqnK2NZTmPxYJ5GqB1O4aRaVjPyNZTWnrQ=";
   };
 
-  cargoHash = "sha256-9EVJGXWE4kfTWs+Ekr13rweH/mcSNG7jmXOMjEMn4hM=";
+  cargoHash = "sha256-hrYWF5WNhLqKMFJJlir7tumxNZqgGm+gK+RI1iDPatM=";
 
   nativeBuildInputs = [
     copyDesktopItems
