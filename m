From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: 0.4.8 -> 0.5.0
Date: Mon, 22 Dec 2025 00:08:28 +0000
Message-ID: <473128.patch.6c9e353c0213@nixpkgs.nixlore.dev>
In-Reply-To: <473128@nixpkgs.nixlore.dev>
References: <473128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473128/commits/6c9e353c0213fd2f754a390635ec21f6baddd883
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veilid/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/veilid/package.nix b/pkgs/by-name/ve/veilid/package.nix
index 1fb0b4a7671d..45691c1a3996 100644
--- a/pkgs/by-name/ve/veilid/package.nix
+++ b/pkgs/by-name/ve/veilid/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "veilid";
-  version = "0.4.8";
+  version = "0.5.0";
 
   src = fetchFromGitLab {
     owner = "veilid";
     repo = "veilid";
     rev = "v${version}";
-    hash = "sha256-ZhF9dMYrd+nui/tw1SuL0i6zB/niBfsd40SQzRgGF6Q=";
+    hash = "sha256-cdFC5KgdLxykXtB2YG/HKJCrEBnw1lYJ3IJkRwMC49s=";
   };
 
-  cargoHash = "sha256-Q4M6cb9xYxeH4O7YL2K8olJ9w8Iq34hYpuJEGGhVN+Y=";
+  cargoHash = "sha256-TtGXCxEEb8PngN3tzybY5P0LgeAMQoxvUp1qSLfj830=";
 
   nativeBuildInputs = [
     capnproto
