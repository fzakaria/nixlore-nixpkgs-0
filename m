From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: orphan
Date: Wed, 08 Apr 2026 09:23:27 +0000
Message-ID: <507835.patch.efbaa29639d7@nixpkgs.nixlore.dev>
In-Reply-To: <507835@nixpkgs.nixlore.dev>
References: <507835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507835/commits/efbaa29639d7fbce89863b075ad5d3e6c7b29bcb
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer using calibre-web and don't have capacity to maintain it.
---
 nixos/modules/services/web-apps/calibre-web.nix | 2 +-
 pkgs/by-name/ca/calibre-web/package.nix         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index 5eb2d452f79f..3813c8027cb0 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -250,5 +250,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ pborzenkov ];
+  meta.maintainers = [ ];
 }
diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 6dd202176fd7..0c2cd0fa6729 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -154,7 +154,7 @@ python3Packages.buildPythonApplication rec {
     # changelog = "https://github.com/janeczku/calibre-web/releases/tag/${src.tag}";
     changelog = "https://github.com/janeczku/calibre-web/compare/0.6.26...${src.rev}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ pborzenkov ];
+    maintainers = [ ];
     mainProgram = "calibre-web";
     platforms = lib.platforms.all;
   };
