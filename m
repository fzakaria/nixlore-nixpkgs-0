From: "ZariTen" <zariten0@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wonderbrushed: 0.45-beta.1 -> 0.45
Date: Sat, 21 Nov 2026 22:43:07 +0000
Message-ID: <591508.patch.afff5e0b8641@nixpkgs.nixlore.dev>
In-Reply-To: <591508@nixpkgs.nixlore.dev>
References: <591508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591508/commits/afff5e0b86410b5545ece7052e84391aca799495
X-GitHub-Login: ZariTen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wonderbrushed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wonderbrushed/package.nix b/pkgs/by-name/wo/wonderbrushed/package.nix
index b9bdc82170b4..e848b182bc70 100644
--- a/pkgs/by-name/wo/wonderbrushed/package.nix
+++ b/pkgs/by-name/wo/wonderbrushed/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wonderbrushed";
-  version = "0.45-beta.1";
+  version = "0.45";
 
   src = fetchFromGitHub {
     owner = "Bhavneeth-Games";
     repo = "Wonderbrushed";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jyXeGFvNxov7NAY9jQp+gnhxBGFUI2dHX0tizlSTCAU=";
+    hash = "sha256-E5Wkm2O17PzRxt9oQcNuUpeRINpkCFowmHhT1svWNjo=";
   };
 
   strictDeps = true;
