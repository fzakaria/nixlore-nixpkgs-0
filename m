From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarts: 0.1.24 -> 0.1.25
Date: Mon, 11 May 2026 03:00:34 +0000
Message-ID: <518912.patch.b7d8c169004b@nixpkgs.nixlore.dev>
In-Reply-To: <518912@nixpkgs.nixlore.dev>
References: <518912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518912/commits/b7d8c169004b5275033f219188556b4d1008c3ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tarts/package.nix b/pkgs/by-name/ta/tarts/package.nix
index 54073990f347..7b29e6943e6d 100644
--- a/pkgs/by-name/ta/tarts/package.nix
+++ b/pkgs/by-name/ta/tarts/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tarts";
-  version = "0.1.24";
+  version = "0.1.25";
 
   src = fetchFromGitHub {
     owner = "oiwn";
     repo = "tarts";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-whkDHgxrHkmYX6hji+z8mc964lQxllaidV8clJhvDqw=";
+    hash = "sha256-l1IJFPRk+JM+JBx7/YFB0IBryzo5ce/ekiJ7Ru2sjKE=";
   };
 
-  cargoHash = "sha256-IZyjwbx7V0kPkmD9r8qrqp4nrJg8g6tepw5bvWlLZBE=";
+  cargoHash = "sha256-6ptR3TjKxqyo5kUgnIyLEpLN9Lw8sFcTiZ4jgn68x5Q=";
 
   meta = {
     description = "Screen saves and visual effects for your terminal";
