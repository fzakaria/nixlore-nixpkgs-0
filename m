From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cygwin.w32api: fix meta maintainers
Date: Sat, 08 Nov 2025 00:59:54 +0000
Message-ID: <459621.patch.da8712fc073d@nixpkgs.nixlore.dev>
In-Reply-To: <459621@nixpkgs.nixlore.dev>
References: <459621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459621/commits/da8712fc073d7e3bfb6e06c62b30a36ed67638ba
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/w32api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
index 4950da53116d..1fcb6d607066 100644
--- a/pkgs/os-specific/cygwin/w32api/default.nix
+++ b/pkgs/os-specific/cygwin/w32api/default.nix
@@ -39,7 +39,7 @@
         license
         ;
       platforms = lib.platforms.unix ++ lib.platforms.windows;
-      teams = [ lib.maintainers.corngood ];
+      maintainers = [ lib.maintainers.corngood ];
     };
   }
   // (
