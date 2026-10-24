From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.1.29 -> 0.1.30
Date: Sat, 24 Oct 2026 20:53:12 +0000
Message-ID: <578495.patch.786c3d3fcc52@nixpkgs.nixlore.dev>
In-Reply-To: <578495@nixpkgs.nixlore.dev>
References: <578495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578495/commits/786c3d3fcc52d4905f0f1546849bba909009a516
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index bc6a09a0088a..2891f11b3902 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -16,7 +16,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.1.29";
+  version = "0.1.30";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3I7dqZXUt9EL9N0omKDezwthFlZ2uWcDk50SpEgR+rY=";
+    hash = "sha256-mGY4efAUOydHVPSQfVmadpla6cnQYEgK6CpZHJzbz3A=";
   };
 
-  cargoHash = "sha256-bgBV8EF5S4E3GjIQy/8KCbKrE1l3V5+ZVR7TFqgo+H8=";
+  cargoHash = "sha256-JxY41Z5HvfsgFdWH5Ec4WQ4SMYy8M3h9al3GxDyTaSY=";
 
   nativeBuildInputs = [
     cmake
