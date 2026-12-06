From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spruce: 1.35.28 -> 1.35.29
Date: Sun, 06 Dec 2026 10:56:55 +0000
Message-ID: <598277.patch.656687aa0141@nixpkgs.nixlore.dev>
In-Reply-To: <598277@nixpkgs.nixlore.dev>
References: <598277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598277/commits/656687aa0141d72c215d6d7f42b0288a2aac3762
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spruce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spruce/package.nix b/pkgs/by-name/sp/spruce/package.nix
index 3a0d08aa6f0c..4f73e245f632 100644
--- a/pkgs/by-name/sp/spruce/package.nix
+++ b/pkgs/by-name/sp/spruce/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "spruce";
-  version = "1.35.28";
+  version = "1.35.29";
 
   src = fetchFromGitHub {
     owner = "geofffranks";
     repo = "spruce";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t3F+unqHXqck90tNipj6feje7ouk/AvXpbWqLNRi+Js=";
+    hash = "sha256-OWdOOZGgYafNF75iAU5mHfm86Nm50udJ28ecod5HJsE=";
   };
 
   vendorHash = null;
