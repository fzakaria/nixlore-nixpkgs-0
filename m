From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anyrun: update repo owner
Date: Wed, 27 Aug 2025 12:13:26 +0000
Message-ID: <437491.patch.a96c6e34bedf@nixpkgs.nixlore.dev>
In-Reply-To: <437491@nixpkgs.nixlore.dev>
References: <437491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437491/commits/a96c6e34bedfde3aed50d88b93906a9355b93772
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyrun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 55e2715533b5..8dba1aa5d24e 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
   version = "0-unstable-2025-08-18";
 
   src = fetchFromGitHub {
-    owner = "kirottu";
+    owner = "anyrun-org";
     repo = "anyrun";
     rev = "bed987ed5dec0b29865b973ad4fce04c5da2ea21";
     hash = "sha256-2iAIrSC4ubTCEM5BeC+R7dywkj9CAV0K6vHbqxCcCtA=";
@@ -62,7 +62,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Wayland-native, highly customizable runner";
-    homepage = "https://github.com/kirottu/anyrun";
+    homepage = "https://github.com/anyrun-org/anyrun";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       khaneliman
