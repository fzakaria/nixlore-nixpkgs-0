From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: 147.0.10 -> 149.0.5
Date: Fri, 22 May 2026 06:40:33 +0000
Message-ID: <522930.patch.ae899dae285b@nixpkgs.nixlore.dev>
In-Reply-To: <522930@nixpkgs.nixlore.dev>
References: <522930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522930/commits/ae899dae285bece4bfb3808c0b0719edd65b31f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 664e79d7976e..1e6c30859bf6 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -29,13 +29,13 @@
   libx11,
   libxshmfence,
   libxcb,
-  version ? "147.0.10",
-  gitRevision ? "d58e84d",
-  chromiumVersion ? "147.0.7727.118",
+  version ? "149.0.5",
+  gitRevision ? "6770623",
+  chromiumVersion ? "149.0.7827.197",
   buildType ? "Release",
   srcHashes ? {
-    aarch64-linux = "sha256-kaRijMDacPcoeCcS31zmRSNOvgozx+uq2M34mD28bu4=";
-    x86_64-linux = "sha256-CHzPofBDhCniDZEpOxXK4I7p57SYjMAY1HVo3Vna0e8=";
+    aarch64-linux = "sha256-cBAvcvs1rAg5EKJkCt81RZYupCWpUNIC/nLt3PJow7Q=";
+    x86_64-linux = "sha256-OPGMBJmvvLiLdBDniBQwx7LmTGGI59AcesJdILSeqcs=";
   },
 }:
 
