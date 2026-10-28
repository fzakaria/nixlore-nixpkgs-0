From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] zenoh-plugin-mqtt: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:33 +0000
Message-ID: <580286.patch.221024019927@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/221024019927b855fabfb59d5f4d9e8b9a6493f0
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix b/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix
index c0b0a1987009..fe15e1f555ba 100644
--- a/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix
+++ b/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh-plugin-mqtt";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-plugin-mqtt";
     tag = finalAttrs.version;
-    hash = "sha256-615EoZlzt49pqD7OifUT0Qs4AifZVpFxwXutvuQvVz8=";
+    hash = "sha256-PEOF4uwkGQNOQmouxQF1wICjnKb+8zCPuUCxwy4uklo=";
   };
 
-  cargoHash = "sha256-ESSkk6+OOXd3P2xyJzjbV6sAIrBrlitqKjvPavQr6E0=";
+  cargoHash = "sha256-canZmych6ACUderi/JbLjGm+nQ1k9tUTG3jMhr4Fj9E=";
 
   # Some test time out
   doCheck = false;
