From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/84] certificate-ripper-jar: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:36 +0000
Message-ID: <575970.patch.ec5e7d70b545@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/ec5e7d70b5455f150092efd55a7f1ef0318b6fd7
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certificate-ripper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/certificate-ripper/package.nix b/pkgs/by-name/ce/certificate-ripper/package.nix
index 38613cb0c202..e2d89e98d61e 100644
--- a/pkgs/by-name/ce/certificate-ripper/package.nix
+++ b/pkgs/by-name/ce/certificate-ripper/package.nix
@@ -24,7 +24,7 @@ buildGraalvmNativeImage (finalAttrs: {
       ./pin-default-maven-plguin-versions.patch
     ];
 
-    mvnHash = "sha256-ZuqPzFL7CJ/H6SBcQMwTMqBsKtlxv9oiQXXfFgMdQpE=";
+    mvnHash = "sha256-wgJpmOVheuU1ZEIq9lbX5KGJt5SKjjrXXISe7y/Wq8k=";
 
     mvnParameters = lib.escapeShellArgs [
       # generate a singular .jar file
