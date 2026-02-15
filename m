From: "David Lynch" <davite3@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: fix offlineCache hash
Date: Sun, 15 Feb 2026 19:45:22 +0000
Message-ID: <490808.patch.80880b05b3d8@nixpkgs.nixlore.dev>
In-Reply-To: <490808@nixpkgs.nixlore.dev>
References: <490808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490808/commits/80880b05b3d8af266f4d2c04c7df90b8dc31d011
X-GitHub-Login: coillteoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index da86620b8d7b..0ca10501e6db 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${finalAttrs.src}/ui/yarn.lock";
-      hash = "sha256-ekhSPWzIgFhwSw0bIlBqu8LTYk3vuJ9VM8eHc3mnHGM=";
+      hash = "sha256-kqBolkQiwZUBic0f+Ek5HwYsOmro1+FStkDLXAre79o=";
     };
 
     nativeBuildInputs = [
