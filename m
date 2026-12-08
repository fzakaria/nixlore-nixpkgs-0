From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkle: 1.26.10 -> 1.26.11
Date: Tue, 08 Dec 2026 05:27:42 +0000
Message-ID: <599069.patch.bfcf39907557@nixpkgs.nixlore.dev>
In-Reply-To: <599069@nixpkgs.nixlore.dev>
References: <599069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599069/commits/bfcf39907557d350cfd7d92005212583fb725916
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index 1d7083512be6..ca4a5d885879 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -51,7 +51,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "sparkle";
-  version = "1.26.10";
+  version = "1.26.11";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -60,7 +60,7 @@ buildNpmPackage (finalAttrs: {
     owner = "xishang0128";
     repo = "sparkle";
     tag = finalAttrs.version;
-    hash = "sha256-X6y6MQM90vQg0TyJnhVkclPUrloE8DfB3D3j24ZmBtw=";
+    hash = "sha256-8l2KHisX1fOi6YuciaaTgqYJaAz9V+9yovm0MZRoBIU=";
   };
 
   npmDeps = null;
@@ -68,7 +68,7 @@ buildNpmPackage (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-5xwTeYerTRvU1nd7JHGRk1P6LNzf5zdS/VrwqBYo0Eg=";
+    hash = "sha256-hbtfoIrFMa5xwjilv9JSpMEV777Lw/fptnn6Hm46Xr8=";
   };
 
   nativeBuildInputs = [
