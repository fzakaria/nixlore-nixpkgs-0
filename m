From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: 0-unstable-2025-05-01 -> 0-unstable-2025-10-12
Date: Tue, 14 Oct 2025 17:10:18 +0000
Message-ID: <452003.patch.37359c537cf3@nixpkgs.nixlore.dev>
In-Reply-To: <452003@nixpkgs.nixlore.dev>
References: <452003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452003/commits/37359c537cf361ebc5be65e2b1cf19e508e3002f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index b5ca7d99096e..f02f26428051 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   finalAttrs: prevAttrs: {
     pname = "nitter";
-    version = "0-unstable-2025-05-01";
+    version = "0-unstable-2025-10-12";
 
     src = fetchFromGitHub {
       owner = "zedeus";
       repo = "nitter";
-      rev = "e40c61a6ae76431c570951cc4925f38523b00a82";
-      hash = "sha256-YOwoN3sC5g9oV1gbIu2TQE4SCAoNDONvEQy9xvzKD/c=";
+      rev = "662ae90e2246c8a01c811f68750b7e5033e0fa69";
+      hash = "sha256-icjbAG/VkhzgKO2dyJYL/yc1VrVmU25Ymkz/41Ckd3M=";
     };
 
     lockFile = ./lock.json;
