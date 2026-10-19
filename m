From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/84] checkstyle: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:39 +0000
Message-ID: <575970.patch.c974ac961a85@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/c974ac961a85177f38956ef4b2fae3595b83882d
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkstyle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
index b5d199cc3d05..68f7b189c168 100644
--- a/pkgs/by-name/ch/checkstyle/package.nix
+++ b/pkgs/by-name/ch/checkstyle/package.nix
@@ -23,7 +23,7 @@ maven.buildMavenPackage (finalAttrs: {
     ./drop-nexus-codehaus-snapshot-plugin-repository.patch
   ];
 
-  mvnHash = "sha256-8HMUvqhvI8dl2E4uPj3qmgwnyY5fAMtbTbXm67P1Wpo=";
+  mvnHash = "sha256-BYIFzshUGsQ+GD3EvTc6j9uZQ/8I3cPrlicCVYhSNrs=";
 
   nativeBuildInputs = [
     maven
