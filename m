From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bentopdf: 2.8.8 -> 2.8.10
Date: Sun, 25 Oct 2026 08:42:24 +0000
Message-ID: <578682.patch.f6383f9d3b9e@nixpkgs.nixlore.dev>
In-Reply-To: <578682@nixpkgs.nixlore.dev>
References: <578682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578682/commits/f6383f9d3b9e65f78b2c8eb19bc00a60375c3089
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
index f9b105b8ecd3..5888e7aeeaec 100644
--- a/pkgs/by-name/be/bentopdf/package.nix
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -8,15 +8,15 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bentopdf";
-  version = "2.8.8";
+  version = "2.8.10";
 
   src = fetchFromGitHub {
     owner = "alam00000";
     repo = "bentopdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dfQXsTEM0dOV9cJpZr5xD+fjruHNHlcOyjDVjmGzREY=";
+    hash = "sha256-BKwus1YcbaMvEfmeW296laf2s5Pbk9ZptYHes9cF754=";
   };
-  npmDepsHash = "sha256-Zj99Oec3kn9pkV+29DqykFw0AGSCFdtCoz49i7o1fUo=";
+  npmDepsHash = "sha256-OvbcC1Hu9T5vkRecuKl6/pdxMv+lurDDJvBwo5iMFLI=";
   npmDepsFetcherVersion = 2;
 
   npmBuildFlags = [
