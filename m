From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statime: 0.4.0 -> 0.5.0
Date: Thu, 03 Dec 2026 19:26:33 +0000
Message-ID: <597179.patch.39ec5eb9a4d2@nixpkgs.nixlore.dev>
In-Reply-To: <597179@nixpkgs.nixlore.dev>
References: <597179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597179/commits/39ec5eb9a4d21d2d912748910a774f11b07c1348
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/statime/package.nix b/pkgs/by-name/st/statime/package.nix
index 456807eb1af1..39a9e02c1337 100644
--- a/pkgs/by-name/st/statime/package.nix
+++ b/pkgs/by-name/st/statime/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statime";
-  version = "0.4.0";
+  version = "0.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pendulum-project";
     repo = "statime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hevR2pGBG70bnGldSyWK6MGs6lA9R1Bj8sko2WwMTvs=";
+    hash = "sha256-2gQ3XeNLw/+l0dVh80ms7SqEkzdVrC8AVq9dL1bKESE=";
   };
 
-  cargoHash = "sha256-6/XUyOYmj5g6sO8RXEofHqsM08bUObFO3GoKgG1pyI0=";
+  cargoHash = "sha256-w0MAYkyBnVAAzCKdAWFINWdOIrBN+lUY3V43C4v4VDI=";
 
   passthru.updateScript = nix-update-script { };
 
