From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.07.26.04 -> 25.08.17.03
Date: Tue, 19 Aug 2025 06:11:47 +0000
Message-ID: <434910.patch.8c8bd562d265@nixpkgs.nixlore.dev>
In-Reply-To: <434910@nixpkgs.nixlore.dev>
References: <434910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434910/commits/8c8bd562d2658170b6a4d8a7ce61577a065f9c62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 3c0bc4477e74..80ee16757d6b 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.07.26.04";
-  buildId = "4981"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "31ee2ad97fd48ec122733c2bdd600913695673b9";
+  version = "25.08.17.03";
+  buildId = "5045"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "977e47bd2addb50ced3a81ee8a006bfc050e8afa";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-bflkZdp7qA0/DM+8UEudgJJ5imfd3QbEBkMbzvv2WGM=";
+    hash = "sha256-VnHuFL+EDHfYdjYNhLQDiNQGK/X97HD3hJ8xAftFzFk=";
   };
 
   nativeBuildInputs = [
