From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badgemagic-rs: 0.1.0-unstable-2025-07-15 -> 0.1.0-unstable-2026-06-28
Date: Mon, 19 Oct 2026 15:27:07 +0000
Message-ID: <576027.patch.fc8589645e5f@nixpkgs.nixlore.dev>
In-Reply-To: <576027@nixpkgs.nixlore.dev>
References: <576027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576027/commits/fc8589645e5fd3ddbf6e3365cf4abc3027edc4a1
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badgemagic-rs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
index 028882981ea4..3d02d1e61890 100644
--- a/pkgs/by-name/ba/badgemagic-rs/package.nix
+++ b/pkgs/by-name/ba/badgemagic-rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "badgemagic-rs";
-  version = "0.1.0-unstable-2025-07-15";
+  version = "0.1.0-unstable-2026-06-28";
 
   src = fetchFromGitHub {
     owner = "fossasia";
     repo = "badgemagic-rs";
-    rev = "5d745ab8fda418204425f3df0e969a98bf479f2d";
-    hash = "sha256-IyPUPNbXkLNz/cuzVuzrD2iCE1ddeO3xkAOKhbrNU+k=";
+    rev = "3ac3c13828f8a111ffe0efb35094d9e3c43d6bf8";
+    hash = "sha256-aCPvMD1qNoEQHvkIdyLwxyEBe4lWHOoiUpYYq9sHmm0=";
   };
 
-  cargoHash = "sha256-jT/pJLqdWGTpQFlnhuZo1FLqRQJWXCD2tuDB2AEyNPQ=";
+  cargoHash = "sha256-BjuGanZRCuFjy23JrHQOI6rPMrfTHcj1uvAHkA4/x8c=";
 
   buildFeatures = [ "cli" ];
 
