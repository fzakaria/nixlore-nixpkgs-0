From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/39] trimmomatic: update maven deps
Date: Sat, 07 Mar 2026 01:30:37 +0000
Message-ID: <497416.patch.a873a7e01f9d@nixpkgs.nixlore.dev>
In-Reply-To: <497416@nixpkgs.nixlore.dev>
References: <497416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497416/commits/a873a7e01f9d071ab2f5ca4819a5aafca7faf6c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trimmomatic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
index 740282aa9ce9..f2a5ec560f8b 100644
--- a/pkgs/by-name/tr/trimmomatic/package.nix
+++ b/pkgs/by-name/tr/trimmomatic/package.nix
@@ -19,7 +19,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-pLUjSVePN++G2XZrdKEdobgBO+UD0PZ9wlhSUlZ7na8=";
   };
 
-  mvnHash = "sha256-1XnVdud8nI2SuEPXnwEmbudM+QAeoSVTn0UZ8PKJH44=";
+  mvnHash = "sha256-J72B3qAVfRZ3lXpNyM1HYmBJQBkzj+J79fLIUJqyPTU=";
 
   nativeBuildInputs = [
     makeWrapper
