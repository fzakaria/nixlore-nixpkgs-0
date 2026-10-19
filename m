From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/84] opendataloader-pdf: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:21 +0000
Message-ID: <575970.patch.b3ba5056a2f8@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/b3ba5056a2f8514d530ae2ecb079b1c8643edce1
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendataloader-pdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opendataloader-pdf/package.nix b/pkgs/by-name/op/opendataloader-pdf/package.nix
index c86e9b293ab2..42e26580321f 100644
--- a/pkgs/by-name/op/opendataloader-pdf/package.nix
+++ b/pkgs/by-name/op/opendataloader-pdf/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/java";
 
-  mvnHash = "sha256-TWp/vlxqlK+8zqDzQySBKpLRUpLCG7Oa1C/1dIlwmsw=";
+  mvnHash = "sha256-Rjz/c3ZDe3jZjWEdPvP132p/13MZ/ivxfY/T2k43lHE=";
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
   nativeBuildInputs = [
