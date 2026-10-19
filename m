From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/84] scenebuilder: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:31 +0000
Message-ID: <575970.patch.0c964ec18ec6@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/0c964ec18ec63c0790b3037b6fb36b9c07812cc5
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenebuilder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scenebuilder/package.nix b/pkgs/by-name/sc/scenebuilder/package.nix
index 13417d717b9d..32a04715608e 100644
--- a/pkgs/by-name/sc/scenebuilder/package.nix
+++ b/pkgs/by-name/sc/scenebuilder/package.nix
@@ -46,7 +46,7 @@ maven.buildMavenPackage rec {
     "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
   ];
 
-  mvnHash = "sha256-fS7dS2Q4ORThLBwDOzJJnRboNNRmhp0RG6Dae9fl+pw=";
+  mvnHash = "sha256-2UbjYbnMzVNplS+GPau+rzUMwc/X56esFkbs7GOosrw=";
 
   nativeBuildInputs = [
     copyDesktopItems
