From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/84] schemaspy: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:27 +0000
Message-ID: <575970.patch.a27710943c29@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/a27710943c296405f19d36011fe2bd727df6ef43
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemaspy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/schemaspy/package.nix b/pkgs/by-name/sc/schemaspy/package.nix
index 2a8922758043..8549a057d7b5 100644
--- a/pkgs/by-name/sc/schemaspy/package.nix
+++ b/pkgs/by-name/sc/schemaspy/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnParameters = "-Dmaven.test.skip=true -Dmaven.buildNumber.skip=true";
-  mvnHash = "sha256-sCVWNzh8m3KvJyYzE2Mn+gbJTSt1/yX44dE4s7HkygU=";
+  mvnHash = "sha256-XMbStix0XAFwsnLM2g+nxNc/USUN0O7mqkHTQRjZG5c=";
 
   nativeBuildInputs = [
     makeWrapper
