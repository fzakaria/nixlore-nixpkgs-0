From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: 28.4.0 -> 29.0.0-dev
Date: Fri, 27 Nov 2026 14:00:12 +0000
Message-ID: <594166.patch.1ea12d7a3242@nixpkgs.nixlore.dev>
In-Reply-To: <594166@nixpkgs.nixlore.dev>
References: <594166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594166/commits/1ea12d7a3242d8ff353d2f7889f4061be49e9c22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index 14ba97e06ef3..4dec6ef14aa7 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -22,7 +22,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gitea";
-  version = "28.4.0";
+  version = "29.0.0-dev";
 
   outputs = [
     "out"
@@ -33,12 +33,12 @@ buildGo127Module (finalAttrs: {
     owner = "go-gitea";
     repo = "gitea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YR9IrLGPRuxiuoIoBwd9MsX+S3r/pqw/D4H5qtRsrmg=";
+    hash = "sha256-2lRSAEv/lUYNrZn6su1UU0PVpZrYwnWV9JoHQmPVxLg=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-DHRcBNzoR3w9T0e20qiX6VD7STH30ql0pRBUbyNeKTU=";
+  vendorHash = "sha256-m2lkBKsJeJ+SRP7mKDu+uVfaM3yEOpJIyW6xqfaII7A=";
 
   postPatch = ''
     substituteInPlace modules/setting/server.go \
@@ -70,7 +70,7 @@ buildGo127Module (finalAttrs: {
       inherit (finalFrontendAttrs) pname version src;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-ali72RBRH2tGUY7n2vQIxnIenxZZ7GdVtVcMAZZwa1w=";
+      hash = "sha256-Q8PJfQ5RPKM1upeujKLd5msANQRj+Fjwz/Q+lqov0yI=";
     };
 
     nativeBuildInputs = [
