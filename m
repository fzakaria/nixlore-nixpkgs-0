From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c99sh: 1.1.1 -> 1.2.0
Date: Thu, 08 Oct 2026 18:46:41 +0000
Message-ID: <571825.patch.207075286d44@nixpkgs.nixlore.dev>
In-Reply-To: <571825@nixpkgs.nixlore.dev>
References: <571825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571825/commits/207075286d442b832909520d6f803b908c730ea3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c9/c99sh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
index ad578c879673..214d6a1fbf7a 100644
--- a/pkgs/by-name/c9/c99sh/package.nix
+++ b/pkgs/by-name/c9/c99sh/package.nix
@@ -14,13 +14,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "c99sh";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "RhysU";
     repo = "c99sh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nLq6J1PRROTOSvScyyXUqwtj10MEfQCHC8YYNd+JxkA=";
+    hash = "sha256-USkwDu6nbk7/Iyv9yLP0E3Dn2+yDLqNDV745KgKZWH0=";
   };
 
   strictDeps = true;
