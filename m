From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/84] mvnd: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:19 +0000
Message-ID: <575970.patch.40d094737367@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/40d094737367c9691aa59cbc5262689e945cfcd2
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvnd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
index 5249dbb8c8fd..3f667a245341 100644
--- a/pkgs/by-name/mv/mvnd/package.nix
+++ b/pkgs/by-name/mv/mvnd/package.nix
@@ -31,7 +31,7 @@ maven.buildMavenPackage (finalAttrs: {
 
   # need graalvm at build-time for the `native-image` tool
   mvnJdk = graalvmPackages.graalvm-ce;
-  mvnHash = "sha256-dgKQj6xa10MkFmxUckwW5FqKS3Tf95aP/RmKXSRqtCg=";
+  mvnHash = "sha256-HjpNumhGLz83YIzpjkodgtj74FkqLSEPZJ/4qCaMkgw=";
 
   nativeBuildInputs = [
     graalvmPackages.graalvm-ce
