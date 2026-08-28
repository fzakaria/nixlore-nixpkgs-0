From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cv: 0.3.71 -> 0.3.72
Date: Fri, 28 Aug 2026 07:56:21 +0000
Message-ID: <557288.patch.eb0af2e12214@nixpkgs.nixlore.dev>
In-Reply-To: <557288@nixpkgs.nixlore.dev>
References: <557288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557288/commits/eb0af2e12214debd4a6c02d298e18a68dc5ca044
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cv/cv/package.nix b/pkgs/by-name/cv/cv/package.nix
index d78489b929e8..94b7867fbbdf 100644
--- a/pkgs/by-name/cv/cv/package.nix
+++ b/pkgs/by-name/cv/cv/package.nix
@@ -6,7 +6,7 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "cv";
-  version = "0.3.71";
+  version = "0.3.72";
   __structuredAttrs = true;
   strictDeps = true;
   dontUnpack = false;
@@ -15,10 +15,10 @@ php.buildComposerProject2 (finalAttrs: {
     owner = "civicrm";
     repo = "cv";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1InNm8ayshrACLUJ4MXb6DTnD9vxRVtwnK9oFAxMMho=";
+    hash = "sha256-haK/DYas0KJjOEyqFcGqGbf2dAikbR7XFdI15fHcZcg=";
   };
 
-  vendorHash = "sha256-7+roKbgbSx00CrHDOwp7yxcSTdq9YDNgTLIdjLT05oM=";
+  vendorHash = "sha256-gL0mleLCSDvR93oQW+O//j/ANs7oYYKfKgGOGQkCFJI=";
 
   installPhase = ''
     runHook preInstall
