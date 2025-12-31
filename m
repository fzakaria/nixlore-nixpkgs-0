From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbhydra2: fix fetchedMavenDeps hash
Date: Wed, 31 Dec 2025 13:49:28 +0000
Message-ID: <475604.patch.c7d44ef8b62b@nixpkgs.nixlore.dev>
In-Reply-To: <475604@nixpkgs.nixlore.dev>
References: <475604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475604/commits/c7d44ef8b62b2ded5c07ddcf3230da2e8c988762
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-SXanl43Fpd7IdhuD1H2LpB5BwvzbbjRNyZYzBvV1XXY= -> sha256-EOVa5CHBdCfpSGwYybqsA5n/q0PZs3XflgIY02pp2sU=
---
 pkgs/by-name/nz/nzbhydra2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index c4d7ec57773e..d9e0e01c2447 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -44,7 +44,7 @@ maven.buildMavenPackage rec {
 
   mvnJdk = jdk;
 
-  mvnHash = "sha256-SXanl43Fpd7IdhuD1H2LpB5BwvzbbjRNyZYzBvV1XXY=";
+  mvnHash = "sha256-EOVa5CHBdCfpSGwYybqsA5n/q0PZs3XflgIY02pp2sU=";
 
   manualMvnArtifacts = [
     "org.springframework.boot:spring-boot-maven-plugin:4.0.0"
