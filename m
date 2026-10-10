From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gomodel: 0.1.107 -> 0.1.109
Date: Sat, 10 Oct 2026 10:47:11 +0000
Message-ID: <572448.patch.6699005cd1c0@nixpkgs.nixlore.dev>
In-Reply-To: <572448@nixpkgs.nixlore.dev>
References: <572448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572448/commits/6699005cd1c0f027833573ad12d333f87a6cc8d0
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomodel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomodel/package.nix b/pkgs/by-name/go/gomodel/package.nix
index de2ffc89f934..8a60eb2c7bc6 100644
--- a/pkgs/by-name/go/gomodel/package.nix
+++ b/pkgs/by-name/go/gomodel/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gomodel";
-  version = "0.1.107";
+  version = "0.1.109";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "ENTERPILOT";
     repo = "GoModel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l1LX6YZWOsIDHiqqcVY6gJ+iRaXHxPUO4movK+L2ad4=";
+    hash = "sha256-LMjMDm6dWfaCPCSZ7oM0ApOxG7KzWSH+Pnqqwmtu000=";
   };
 
-  vendorHash = "sha256-miLdqw7XJEgX23cZPwL6C09cYXZfVM5uzJhYIJRKC/Y=";
+  vendorHash = "sha256-KtkO4tElOfeGbaF7NCMB3BZd1Dmo1s1XMh1w+gm+/y0=";
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/web/dashboard";
     hash = "sha256-w/Q0PQeX3HmbRRZi3uT5slPVmY/H5Y1nVOeYtgCpRVE=";
