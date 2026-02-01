From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tigervnc: 1.15.0 -> 1.16.0
Date: Sun, 01 Feb 2026 03:04:25 +0000
Message-ID: <485823.patch.f796ccca84df@nixpkgs.nixlore.dev>
In-Reply-To: <485823@nixpkgs.nixlore.dev>
References: <485823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485823/commits/f796ccca84df7ff8be82a88208973ea421cb05fd
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigervnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 1d5eaa922dfc..b124e5535728 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -46,14 +46,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.15.0";
+  version = "1.16.0";
   pname = "tigervnc";
 
   src = fetchFromGitHub {
     owner = "TigerVNC";
     repo = "tigervnc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZuuvRJe/lAqULWObPxGHVJrDPCTK4IVSqX0K1rWOctw=";
+    hash = "sha256-aIQcFX4GQ0VniacjYherpUSgzM55Han9oMvbjMUYgfE=";
   };
 
   postPatch =
