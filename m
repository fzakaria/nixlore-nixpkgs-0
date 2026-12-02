From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pages-cli: 1.13.1 -> 1.13.2
Date: Wed, 02 Dec 2026 18:00:28 +0000
Message-ID: <596734.patch.50461f767de5@nixpkgs.nixlore.dev>
In-Reply-To: <596734@nixpkgs.nixlore.dev>
References: <596734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596734/commits/50461f767de5fbc6fe087ba457ee5840bcaddbd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pages-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-pages-cli/package.nix b/pkgs/by-name/gi/git-pages-cli/package.nix
index 69ec9eaaa646..a9c9267f7f19 100644
--- a/pkgs/by-name/gi/git-pages-cli/package.nix
+++ b/pkgs/by-name/gi/git-pages-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-pages-cli";
-  version = "1.13.1";
+  version = "1.13.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "git-pages";
     repo = "git-pages-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZzoGIDt4tUxNLlQkPVJeGmSqNPhTL6HfX+3gnKnbvY4=";
+    hash = "sha256-QApBaWsVCgRgYg39LuOvyex+/Datr1bbYd78JxlHrQg=";
   };
 
-  vendorHash = "sha256-gmMKG0m/XRuH0x4vRZFAbC+5ouO8r/6Ji7suHiv7jiA=";
+  vendorHash = "sha256-FCn6V757N3Ytohp4zS/JnEtCEwjmO085Is0CHu08StY=";
 
   ldflags = [
     "-X"
