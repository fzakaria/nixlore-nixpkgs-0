From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cygwin.w32api: unset meta.broken
Date: Fri, 05 Dec 2025 22:09:13 +0000
Message-ID: <468240.patch.879547284134@nixpkgs.nixlore.dev>
In-Reply-To: <468240@nixpkgs.nixlore.dev>
References: <468240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468240/commits/879547284134ba9e78fb85073e63ab2fa079e218
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was limit to cygwin in:
9dd0669e491ee8ce9064ab94a8301b189eabf075

It was then then marked broken in:
1d6417784e142778bedc5056d3610deea51aa96e.

(cherry picked from commit 1ef91d7e820d4c9b0ff190924ee8479c6f905247)
---
 pkgs/os-specific/cygwin/w32api/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
index c8dd0cb670c1..bee269007663 100644
--- a/pkgs/os-specific/cygwin/w32api/default.nix
+++ b/pkgs/os-specific/cygwin/w32api/default.nix
@@ -32,8 +32,6 @@
     };
 
     meta = {
-      # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-      broken = true;
       description = "MinGW w32api package for Cygwin";
       inherit (windows.mingw_w64_headers.meta)
         homepage
