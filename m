From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomuks-desktop: fix build for gomuks 26.09
Date: Sat, 19 Sep 2026 15:36:02 +0000
Message-ID: <564964.patch.43740219505d@nixpkgs.nixlore.dev>
In-Reply-To: <564964@nixpkgs.nixlore.dev>
References: <564964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564964/commits/43740219505d4e01d08eab81c63e66b67becf960
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
index fcf203c1d000..fdb353dc76dc 100644
--- a/pkgs/by-name/go/gomuks-desktop/package.nix
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -25,7 +25,7 @@ buildNpmPackage (finalAttrs: {
   npmBuildScript = "package";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-nyf59B0QV5MjMCUwc12lZduZt6y761QKolmgM9mR4qQ=";
+  npmDepsHash = "sha256-eAQev2MSzweUVofoLceFCrL1OMsqYXmegpHKgJwHDXA=";
 
   patches = [
     # allow specifying location of icons and gomuks-web binary at runtime
