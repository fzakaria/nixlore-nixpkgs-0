From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt: 0.12.6 -> 0.12.7
Date: Wed, 19 Aug 2026 04:20:06 +0000
Message-ID: <554172.patch.3a9a2e58e381@nixpkgs.nixlore.dev>
In-Reply-To: <554172@nixpkgs.nixlore.dev>
References: <554172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554172/commits/3a9a2e58e3811e294d978af1d3500a3fe5586e65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basalt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basalt/package.nix b/pkgs/by-name/ba/basalt/package.nix
index 79ba8402ca3d..83376e2f7c0f 100644
--- a/pkgs/by-name/ba/basalt/package.nix
+++ b/pkgs/by-name/ba/basalt/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "basalt";
-  version = "0.12.6";
+  version = "0.12.7";
 
   src = fetchFromGitHub {
     owner = "erikjuhani";
     repo = "basalt";
     tag = "basalt/v${finalAttrs.version}";
-    hash = "sha256-MlKrVxNU9PNakIA9hiv5ll7ImkPDekQnassWFO/smkE=";
+    hash = "sha256-vhOJJ1U53fdUZKeM4alkYJ1sDND4ojxBSqrvrxSjkc8=";
   };
 
-  cargoHash = "sha256-sTU0AUwR5xdnqLvrRycxuMk+KNcsEcYU3XvyODKT1Ns=";
+  cargoHash = "sha256-wSlF7wbFsiqbud5cSUvfZypcgErktAJ86js0UpDJEgo=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
