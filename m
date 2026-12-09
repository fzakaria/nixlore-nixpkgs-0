From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-cli: 0.14.1 -> 0.15.0
Date: Wed, 09 Dec 2026 16:36:02 +0000
Message-ID: <599912.patch.963ec2580dba@nixpkgs.nixlore.dev>
In-Reply-To: <599912@nixpkgs.nixlore.dev>
References: <599912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599912/commits/963ec2580dba26c05eda18bea2435ced79587831
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
index 3ac11bd21cdb..f8a537a5b834 100644
--- a/pkgs/by-name/ko/kotlin-cli/package.nix
+++ b/pkgs/by-name/ko/kotlin-cli/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kotlin-cli";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchurl {
     url = "https://packages.jetbrains.team/maven/p/amper/amper/org/jetbrains/kotlin/kotlin-cli/${finalAttrs.version}/kotlin-cli-${finalAttrs.version}-dist.tgz";
-    hash = "sha256-OftffgvVFIoC9VGeiNeHUvsE5xndsIYlj/V+lNg8D8s=";
+    hash = "sha256-sbvT+klXcdTA8fNa1F0kV++95osLTa2qmM+HkNtF4/A=";
   };
   sourceRoot = ".";
   dontBuild = true;
