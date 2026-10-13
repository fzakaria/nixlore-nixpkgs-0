From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seconlay: 0-unstable-2026-09-01 -> 0-unstable-2026-10-08
Date: Tue, 13 Oct 2026 21:05:14 +0000
Message-ID: <573769.patch.b268385f6a0c@nixpkgs.nixlore.dev>
In-Reply-To: <573769@nixpkgs.nixlore.dev>
References: <573769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573769/commits/b268385f6a0cc66b63a390b92dc80dbee23bc89a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seconlay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seconlay/package.nix b/pkgs/by-name/se/seconlay/package.nix
index c184596add9a..a914ec699f81 100644
--- a/pkgs/by-name/se/seconlay/package.nix
+++ b/pkgs/by-name/se/seconlay/package.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "seconlay";
-  version = "0-unstable-2026-09-01";
+  version = "0-unstable-2026-10-08";
 
   src = fetchFromGitLab {
     group = "alasca.cloud";
     owner = "scl";
     repo = "scl-management";
-    rev = "6959d2c87e2625bfc36d70d4e8b92d5ea6409118";
-    hash = "sha256-0AvNMe1yq1AWmDvoWi3x4gXQ5Y3Ho+n3alQ+dc8rlHM=";
+    rev = "bbdf7c5924e9e92a85b282789245092809eb211c";
+    hash = "sha256-6Q1Vi5JFGsc8RAk8HYmD+KvEFs89vTrsttrvuYQBHRo=";
   };
 
   cargoHash = "sha256-njFKZScbr+owYMsqvDwdDnwd4hzxHcPqPoElF0U1u7c=";
