From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libxc: fix build
Date: Fri, 16 Oct 2026 12:14:32 +0000
Message-ID: <574816.patch.8dad6f8f0f3f@nixpkgs.nixlore.dev>
In-Reply-To: <574816@nixpkgs.nixlore.dev>
References: <574816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574816/commits/8dad6f8f0f3f6bd2aadc9237c10261d103c61cbf
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix pname to pylibxc to pass the metadata check
---
 pkgs/by-name/li/libxc/python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxc/python.nix b/pkgs/by-name/li/libxc/python.nix
index 86d9fb4aaace..6245bfa37e22 100644
--- a/pkgs/by-name/li/libxc/python.nix
+++ b/pkgs/by-name/li/libxc/python.nix
@@ -8,8 +8,8 @@
 }:
 
 buildPythonPackage {
+  pname = "pylibxc";
   inherit (libxc)
-    pname
     version
     src
     patches
