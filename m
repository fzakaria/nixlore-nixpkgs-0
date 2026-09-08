From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgroll: 0.16.2 -> 0.16.3
Date: Tue, 08 Sep 2026 19:38:47 +0000
Message-ID: <561396.patch.febf0d8190d9@nixpkgs.nixlore.dev>
In-Reply-To: <561396@nixpkgs.nixlore.dev>
References: <561396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561396/commits/febf0d8190d93eafa3a323f252a34be6136e7609
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgroll/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgroll/package.nix b/pkgs/by-name/pg/pgroll/package.nix
index dd928e4e54e3..69b445827ff2 100644
--- a/pkgs/by-name/pg/pgroll/package.nix
+++ b/pkgs/by-name/pg/pgroll/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgroll";
-  version = "0.16.2";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "xataio";
     repo = "pgroll";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pvc+hKWUY8OPKMU4QNwuTlw8ewhiDrFcS1q/hcOzqSk=";
+    hash = "sha256-J5Q5GFw/t6/FRraO7v0vF+s58zJABhRHr2wpeNlLH3c=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-/oEZbST2Q2HG+qu8nH+mdk/U58aTMznndDHDbFg8fCk=";
+  vendorHash = "sha256-9s6+EXfo5+Tn3LVo/GMzj7DnczAR2NkiiKze1EcRH1Q=";
 
   excludedPackages = [
     "dev"
