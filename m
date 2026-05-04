From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] mlv-app: move updateScript to passthru
Date: Mon, 04 May 2026 14:38:12 +0000
Message-ID: <516531.patch.e40a7abeb0b8@nixpkgs.nixlore.dev>
In-Reply-To: <516531@nixpkgs.nixlore.dev>
References: <516531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516531/commits/e40a7abeb0b8fb42e3bd72f0a403862ba0837c5d
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlv-app/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ml/mlv-app/package.nix b/pkgs/by-name/ml/mlv-app/package.nix
index 9be0365f2bd9..3868d679b9b8 100644
--- a/pkgs/by-name/ml/mlv-app/package.nix
+++ b/pkgs/by-name/ml/mlv-app/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "All in one MLV processing app that is pretty great";
