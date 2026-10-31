From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bundle-licenses: 4.2.0 -> 5.0.0
Date: Sat, 31 Oct 2026 17:22:52 +0000
Message-ID: <581473.patch.a2b303979ecf@nixpkgs.nixlore.dev>
In-Reply-To: <581473@nixpkgs.nixlore.dev>
References: <581473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581473/commits/a2b303979ecf65e4f5197a432067201848e4eb73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bundle-licenses/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bundle-licenses/package.nix b/pkgs/by-name/ca/cargo-bundle-licenses/package.nix
index de037be1eb43..3a64bb4208c1 100644
--- a/pkgs/by-name/ca/cargo-bundle-licenses/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle-licenses/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bundle-licenses";
-  version = "4.2.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "sstadick";
     repo = "cargo-bundle-licenses";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-L3hmgDwzL6lLa0LCg/V5QeNK2U1u2dJMO4+t6W1UvxI=";
+    hash = "sha256-j9ZqJ2V+QgFvm73lEEHyTmd7yIy/XJCMqSWr+2XtTno=";
   };
 
-  cargoHash = "sha256-HHBFT4u0NPjhKJa3KNg8/AgkgNoFUkMWmioVaXYlD2M=";
+  cargoHash = "sha256-45CBzufJIKxrK4TciKGej8iEXL98Tx2CK/jD+yErJUg=";
 
   meta = {
     description = "Generate a THIRDPARTY file with all licenses in a cargo project";
