From: "kanywst" <45947799+kanywst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y509: 1.15.0 -> 1.18.0
Date: Thu, 03 Dec 2026 15:09:53 +0000
Message-ID: <597081.patch.fe52f8a10c0a@nixpkgs.nixlore.dev>
In-Reply-To: <597081@nixpkgs.nixlore.dev>
References: <597081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597081/commits/fe52f8a10c0ad52003a47083ed76ad73ebd06589
X-GitHub-Login: kanywst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/y5/y509/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/y5/y509/package.nix b/pkgs/by-name/y5/y509/package.nix
index 6e9cc4dc2cc4..5ef97e8ff00d 100644
--- a/pkgs/by-name/y5/y509/package.nix
+++ b/pkgs/by-name/y5/y509/package.nix
@@ -10,18 +10,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "y509";
-  version = "1.15.0";
+  version = "1.18.0";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "kanywst";
+    owner = "dyokto";
     repo = "y509";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7fpFf3zzTScVbypAYAaVeIwuTRtnlNLyYRVzBAoQhu8=";
+    hash = "sha256-LMwLNkhOp8iOW6c1YioNFXYOID2oCQL+4hXxj89Qln4=";
   };
 
-  vendorHash = "sha256-3zjHwlh5ZiyU0UCEYZ42TBQ9MTvBoYd2LJhGANmPXbo=";
+  vendorHash = "sha256-I1olXZCweGq/zqyQbPevWB646BKMmsKZvmE4NT7xbf8=";
 
   subPackages = [ "cmd/y509" ];
 
@@ -29,7 +29,7 @@ buildGo127Module (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-X=github.com/kanywst/y509/internal/version.Version=${finalAttrs.version}"
+    "-X=github.com/dyokto/y509/internal/version.Version=${finalAttrs.version}"
   ];
 
   postInstall = ''
@@ -58,8 +58,8 @@ buildGo127Module (finalAttrs: {
       STARTTLS. The validate subcommand exits non-zero on anything a TLS client
       would reject, with optional JSON output for CI.
     '';
-    homepage = "https://github.com/kanywst/y509";
-    changelog = "https://github.com/kanywst/y509/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/dyokto/y509";
+    changelog = "https://github.com/dyokto/y509/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kanywst ];
     mainProgram = "y509";
