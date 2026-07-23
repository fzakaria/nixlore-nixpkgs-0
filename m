From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ygot: 0.34.0 -> 0.35.0
Date: Thu, 23 Jul 2026 10:13:22 +0000
Message-ID: <544828.patch.15921b5e940d@nixpkgs.nixlore.dev>
In-Reply-To: <544828@nixpkgs.nixlore.dev>
References: <544828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544828/commits/15921b5e940d4096e9978bb93bd8e1730316d141
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/ygot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yg/ygot/package.nix b/pkgs/by-name/yg/ygot/package.nix
index 446cd8973181..891ba0b075bd 100644
--- a/pkgs/by-name/yg/ygot/package.nix
+++ b/pkgs/by-name/yg/ygot/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ygot";
-  version = "0.34.0";
+  version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = "openconfig";
     repo = "ygot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/dE3IsooCuIi3e+1RRA50wKB2NE8ohf46wFqZcdFKq0=";
+    hash = "sha256-YEL0c3bd8HnpjSrnWduq9Qkrrq9x3bIcEMBUMFIM4ms=";
   };
 
-  vendorHash = "sha256-66hugAa31RWQxGNsVpfyLzZoXbW7KQ73ggvvInn8dw8=";
+  vendorHash = "sha256-WYlITTyY6hGKn+lyr8FRdo/c8kcOYd9qJb3pDKBqwak=";
 
   excludedPackages = [
     "demo/*"
