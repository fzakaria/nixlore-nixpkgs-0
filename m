From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cljfmt: 0.16.5 -> 0.16.6
Date: Fri, 09 Oct 2026 10:37:55 +0000
Message-ID: <572087.patch.09f7a7ca56b2@nixpkgs.nixlore.dev>
In-Reply-To: <572087@nixpkgs.nixlore.dev>
References: <572087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572087/commits/09f7a7ca56b26caae6883002dd16994bbd8e42d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cljfmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cljfmt/package.nix b/pkgs/by-name/cl/cljfmt/package.nix
index e88fe7768983..30f9d1e7e4b0 100644
--- a/pkgs/by-name/cl/cljfmt/package.nix
+++ b/pkgs/by-name/cl/cljfmt/package.nix
@@ -8,11 +8,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "cljfmt";
-  version = "0.16.5";
+  version = "0.16.6";
 
   src = fetchurl {
     url = "https://github.com/weavejester/cljfmt/releases/download/${finalAttrs.version}/cljfmt-${finalAttrs.version}-standalone.jar";
-    hash = "sha256-ywBX1WNMbDL9Nm8GBu3jDyfB8dAgMd8PfadX6Bdvmlk=";
+    hash = "sha256-iyXosbUQs5pZarXHHdV2xZLTsFU+XP1CqRrndUELtvk=";
   };
 
   extraNativeImageBuildArgs = [
