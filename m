From: "t-monaghan" <tomaghan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sesh: 2.29.0 -> 2.30.1
Date: Wed, 16 Sep 2026 04:21:52 +0000
Message-ID: <563767.patch.15dc5d74335a@nixpkgs.nixlore.dev>
In-Reply-To: <563767@nixpkgs.nixlore.dev>
References: <563767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563767/commits/15dc5d74335aeb029ed5aea77591fbc00853dac0
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index 5c51dbea3d96..df7b9ba24370 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -8,7 +8,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "sesh";
-  version = "2.29.0";
+  version = "2.30.1";
   __structuredAttrs = true;
 
   nativeBuildInputs = [
@@ -20,7 +20,7 @@ buildGo127Module (finalAttrs: {
     owner = "joshmedeski";
     repo = "sesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iP3D6wKqjFoWtKJ3Y9ndowvsvPfompBU+J0XQbnCeYE=";
+    hash = "sha256-dPKi/QWrOb91QVm3YBX6tXjkspJYns6E9NGK0cQrmr0=";
   };
 
   # NOTE: prevent crash when getting vendor deps/hash
