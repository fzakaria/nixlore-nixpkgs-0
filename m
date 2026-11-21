From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inori: 0.3.0 -> 0.4.1
Date: Sat, 21 Nov 2026 20:20:01 +0000
Message-ID: <591448.patch.e712632d3ab0@nixpkgs.nixlore.dev>
In-Reply-To: <591448@nixpkgs.nixlore.dev>
References: <591448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591448/commits/e712632d3ab006118e929f93f221dc48fab1dbf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inori/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
index 1e3bb3f51a1f..2dd7da42adc3 100644
--- a/pkgs/by-name/in/inori/package.nix
+++ b/pkgs/by-name/in/inori/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inori";
-  version = "0.3.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "eshrh";
     repo = "inori";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kd04NXv07zJgvvJi+Fx4jbXmip++A2K7KPfEt3Fdkbs=";
+    hash = "sha256-YsZy8eClhu8uKBTQY7K1E4dKxOQ9icPexxGPlwWTEPU=";
   };
 
-  cargoHash = "sha256-MlANGTStN1Z82eyFzWTwc678k0irlYuPf+i5fAES6v4=";
+  cargoHash = "sha256-aiSSDThNRZgSE5B36B+LsIbQdA/hoY86vTXkkZuG16I=";
 
   passthru.updateScript = nix-update-script { };
 
