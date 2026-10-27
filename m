From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] gomuks-desktop: fix build for gomuks 26.09
Date: Tue, 27 Oct 2026 20:15:54 +0000
Message-ID: <579776.patch.6f0bc8cec318@nixpkgs.nixlore.dev>
In-Reply-To: <579776@nixpkgs.nixlore.dev>
References: <579776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579776/commits/6f0bc8cec3186a2b0a8d8458e3dcc7e4bcc84794
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43740219505d4e01d08eab81c63e66b67becf960)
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
