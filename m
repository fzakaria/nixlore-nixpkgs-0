From: "Hennie Marais" <hennie@sulimo.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fixup sourceRoot
Date: Sat, 18 Oct 2025 08:37:36 +0000
Message-ID: <453160.patch.f3c321c7ec52@nixpkgs.nixlore.dev>
In-Reply-To: <453160@nixpkgs.nixlore.dev>
References: <453160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453160/commits/f3c321c7ec52d2473646aa621829faf24806ad42
X-GitHub-Login: hjsmarais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kairpods/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kairpods/package.nix b/pkgs/by-name/ka/kairpods/package.nix
index 004ae7a179da..fb058427a4ef 100644
--- a/pkgs/by-name/ka/kairpods/package.nix
+++ b/pkgs/by-name/ka/kairpods/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-y/WO0y3IPdhXOnsa+//HLXWEk7gs+MH0K62QUcnveiw=";
 
-  sourceRoot = "${src.name}/service";
+  sourceRoot = "${finalAttrs.src.name}/service";
 
   nativeBuildInputs = [
     pkg-config
