From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobgpd: 4.11.0 -> 4.12.0
Date: Tue, 01 Dec 2026 22:45:28 +0000
Message-ID: <596318.patch.c3f8d55e6850@nixpkgs.nixlore.dev>
In-Reply-To: <596318@nixpkgs.nixlore.dev>
References: <596318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596318/commits/c3f8d55e685058195966d4cbaaee16ccf9f49ccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobgpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gobgpd/package.nix b/pkgs/by-name/go/gobgpd/package.nix
index 6117a36fcb10..6717b017040a 100644
--- a/pkgs/by-name/go/gobgpd/package.nix
+++ b/pkgs/by-name/go/gobgpd/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gobgpd";
-  version = "4.11.0";
+  version = "4.12.0";
 
   src = fetchFromGitHub {
     owner = "osrg";
     repo = "gobgp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lqXEV0Ptk4OpJ6cRWqW2gZb6HSbL3Ue/M3+vcRqEGfg=";
+    hash = "sha256-Wfk+B0o6WBZXZMAR+CmrhVnaAaEcN+HvXln0nVYNDDs=";
   };
 
   vendorHash = "sha256-qQrA5uR6f/MAWSV8Sn9eibUCXanV304LqDLzfJRdPSQ=";
