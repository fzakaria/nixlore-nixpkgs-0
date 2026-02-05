From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: 0-unstable-2025-12-24 -> 0-unstable-2026-01-29
Date: Thu, 05 Feb 2026 12:00:17 +0000
Message-ID: <487211.patch.5f1d65fee0be@nixpkgs.nixlore.dev>
In-Reply-To: <487211@nixpkgs.nixlore.dev>
References: <487211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487211/commits/5f1d65fee0bea2ed985337fcb5c47b6d972cc821
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index 74ef6fa07bd3..91fb44d61a3e 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   finalAttrs: prevAttrs: {
     pname = "nitter";
-    version = "0-unstable-2025-12-24";
+    version = "0-unstable-2026-01-29";
 
     src = fetchFromGitHub {
       owner = "zedeus";
       repo = "nitter";
-      rev = "a92e79ebc3581702dc427434a782a5fc1d28cc91";
-      hash = "sha256-bCogvVO99HPiZZOMDd0IDBNGBKIZ+My493SnbK+6HxM=";
+      rev = "a45227b8835719dfb443600052d69374db8b515c";
+      hash = "sha256-e6u+CBdOoxLnxC4L1vE7XFr7YlXQ379Ow+khohSXNpg=";
     };
 
     lockFile = ./lock.json;
