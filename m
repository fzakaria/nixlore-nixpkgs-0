From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocelot: 0.5.2 -> 0.5.5
Date: Sun, 29 Nov 2026 23:48:46 +0000
Message-ID: <595297.patch.18a907444f80@nixpkgs.nixlore.dev>
In-Reply-To: <595297@nixpkgs.nixlore.dev>
References: <595297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595297/commits/18a907444f80c6193553c89666d10c15d5ff5fa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocelot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocelot/package.nix b/pkgs/by-name/oc/ocelot/package.nix
index 3247bc247292..62d60a2f9cf4 100644
--- a/pkgs/by-name/oc/ocelot/package.nix
+++ b/pkgs/by-name/oc/ocelot/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ocelot";
-  version = "0.5.2";
+  version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "xrelkd";
     repo = "ocelot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z0RKEHeDhHjZtqXWueASMgiqnFRNsPe2rdoC7LZ/Mh8=";
+    hash = "sha256-CNfWN88HQrpSEZk4D3X+UXWIt6/4b0tm4i01q5b5E2c=";
   };
 
-  cargoHash = "sha256-rJoIElM7fYg+oEV5idUNGys88x6dFeO4Ux8TxJKNqPU=";
+  cargoHash = "sha256-nZtONsao5S8P0rCz4X3m48LmK1yRTmGf3TTPa9+ilnI=";
 
   nativeBuildInputs = [
     installShellFiles
