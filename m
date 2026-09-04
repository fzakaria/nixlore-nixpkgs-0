From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-firmware: 1.0.76 -> 1.0.78
Date: Fri, 04 Sep 2026 00:48:19 +0000
Message-ID: <559711.patch.fab249c662e9@nixpkgs.nixlore.dev>
In-Reply-To: <559711@nixpkgs.nixlore.dev>
References: <559711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559711/commits/fab249c662e973559b3cca617208bc1cf8ddf0a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system76-firmware/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/system76-firmware/package.nix b/pkgs/by-name/sy/system76-firmware/package.nix
index d10a10d68b08..1943f4f2acc5 100644
--- a/pkgs/by-name/sy/system76-firmware/package.nix
+++ b/pkgs/by-name/sy/system76-firmware/package.nix
@@ -12,13 +12,13 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "system76-firmware";
   # Check Makefile when updating, make sure postInstall matches make install
-  version = "1.0.76";
+  version = "1.0.78";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "system76-firmware";
     rev = finalAttrs.version;
-    sha256 = "sha256-WODPJ9uW81hNOuXF1OfBcI4ByXi6lKEFt4mN6qd5i0Q=";
+    sha256 = "sha256-3fwMEbKjyyxv9s/p9PjSLt5qdVZGJy8B0FmGBmr89+w=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--workspace" ];
 
-  cargoHash = "sha256-UTc4z2ulhwefQQtudkTq3GO8YygPXcBlrxIYURX2jYc=";
+  cargoHash = "sha256-Yy5WFRmrrmo0FuO8n18Bf6YJzYV82Z4kLfJ/zNGuAkI=";
 
   # Purposefully don't install systemd unit file, that's for NixOS
   postInstall = ''
