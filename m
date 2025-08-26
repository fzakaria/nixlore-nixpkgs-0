From: "David Flanagan" <david@rawkode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickup: 3.5.87 -> 3.5.120
Date: Tue, 26 Aug 2025 19:02:56 +0000
Message-ID: <437226.patch.9c7a4e38addd@nixpkgs.nixlore.dev>
In-Reply-To: <437226@nixpkgs.nixlore.dev>
References: <437226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437226/commits/9c7a4e38addd759d35e6030f2b6ef29196056628
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index 4d1ec6b6030b..fe6a05d37577 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -7,12 +7,12 @@
 }:
 let
   pname = "clickup";
-  version = "3.5.87";
+  version = "3.5.120";
 
   src = fetchurl {
     # Using archive.org because the website doesn't store older versions of the software.
-    url = "https://web.archive.org/web/20250419020454/https://desktop.clickup.com/linux";
-    hash = "sha256-+Et+N8ZR5pJ8dvsU/tZa+LLpatooTnq3D24c6t1NS18=";
+    url = "https://web.archive.org/web/20250802083833/https://desktop.clickup.com/linux";
+    hash = "sha256-LVHgXqTxDTsnVJ3zx74TzaSrEs2OD0wl0eioPd4+484=";
   };
 
   appimage = appimageTools.wrapType2 {
