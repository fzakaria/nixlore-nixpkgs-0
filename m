From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxsqlite3: 4.11.2 -> 4.12.8
Date: Wed, 11 Mar 2026 15:20:35 +0000
Message-ID: <498907.patch.f4753af2f6f1@nixpkgs.nixlore.dev>
In-Reply-To: <498907@nixpkgs.nixlore.dev>
References: <498907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498907/commits/f4753af2f6f1599db0293194694c04a1dd4070d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxsqlite3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wx/wxsqlite3/package.nix b/pkgs/by-name/wx/wxsqlite3/package.nix
index da7760010b34..95f4bab588b1 100644
--- a/pkgs/by-name/wx/wxsqlite3/package.nix
+++ b/pkgs/by-name/wx/wxsqlite3/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxsqlite3";
-  version = "4.11.2";
+  version = "4.12.8";
 
   src = fetchFromGitHub {
     owner = "utelle";
     repo = "wxsqlite3";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-RSAA4wZRouGPpIekfSXA8cTUb9ByCK2GbV5/mcJ/6eQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sZRDEGxTf1Fl77gWma9vkUVDyFC7sC5L5/zJkmRQ4Es=";
   };
 
   enableParallelBuilding = true;
