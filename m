From: "Duane McKinney" <dmckinney@dabmi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fix all-packages
Date: Sat, 02 May 2026 14:34:45 +0000
Message-ID: <515887.patch.da047f712964@nixpkgs.nixlore.dev>
In-Reply-To: <515887@nixpkgs.nixlore.dev>
References: <515887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515887/commits/da047f712964934128e3b3a1f2a2f780d1a49c23
X-GitHub-Login: DewJunkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee06ca3ffbb6..7f2b608a75e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1963,9 +1963,9 @@ with pkgs;
   };
 
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
-    citrix_workspace_25_08_10
+    citrix_workspace_26_01_0
     ;
-  citrix_workspace = citrix_workspace_25_08_10;
+  citrix_workspace = citrix_workspace_26_01_0;
 
   colord-gtk4 = colord-gtk.override { withGtk4 = true; };
 
