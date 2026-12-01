From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zettlr: 4.10.0 -> 4.11.0
Date: Tue, 01 Dec 2026 00:54:01 +0000
Message-ID: <595888.patch.fa9d2502be8c@nixpkgs.nixlore.dev>
In-Reply-To: <595888@nixpkgs.nixlore.dev>
References: <595888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595888/commits/fa9d2502be8c977e9e8005fb4e17ed60e70c770a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zettlr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index f54a3d27718f..f8e8c077db6a 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -10,11 +10,11 @@
 appimageTools.wrapType2 (finalAttrs: {
 
   pname = "zettlr";
-  version = "4.10.0";
+  version = "4.11.0";
 
   src = fetchurl {
     url = "https://github.com/Zettlr/Zettlr/releases/download/v${finalAttrs.version}/Zettlr-${finalAttrs.version}-x86_64.appimage";
-    hash = "sha256-v290WMI3eBjV1O0AinIcKVvsLCXVcM+PVNBT+IGVCPw=";
+    hash = "sha256-6bVAbWLiyeX+862wkod2adhJ0Wohc3XE4XNs+ceqm9c=";
   };
 
   extraPkgs = pkgs: [
