From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/84] openrefine: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:22 +0000
Message-ID: <575970.patch.ff2bdbc88aea@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/ff2bdbc88aea276652f0b3099007cfed9abefb34
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrefine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openrefine/package.nix b/pkgs/by-name/op/openrefine/package.nix
index cb29771172c1..ab0a43d86cd3 100644
--- a/pkgs/by-name/op/openrefine/package.nix
+++ b/pkgs/by-name/op/openrefine/package.nix
@@ -55,7 +55,7 @@ maven.buildMavenPackage rec {
 
   mvnJdk = jdk;
   mvnParameters = "-pl !packaging";
-  mvnHash = "sha256-FvHM9pZ50kMv6RlPvpTWqrNM81WBZxArYDqtjHpFQjg=";
+  mvnHash = "sha256-ub2ETaZ06tflEO1CI1phNydfM9VZrk1iaBB3eqJ62TY=";
   mvnFetchExtraArgs.env = {
     inherit (env) SOURCE_DATE_EPOCH;
   };
