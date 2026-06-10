From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nextcloud34: init at 34.0.0
Date: Wed, 10 Jun 2026 09:22:37 +0000
Message-ID: <530277.patch.7bae25c8e5a2@nixpkgs.nixlore.dev>
In-Reply-To: <530277@nixpkgs.nixlore.dev>
References: <530277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530277/commits/7bae25c8e5a210a952831c4ba7ec50e7aff077f6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 34a708f9ef84..fbc73ba3f394 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -5,6 +5,7 @@
   nixosTests,
   nextcloud32Packages,
   nextcloud33Packages,
+  nextcloud34Packages,
 }:
 
 let
@@ -64,6 +65,12 @@ in
     packages = nextcloud33Packages;
   };
 
+  nextcloud34 = generic {
+    version = "34.0.0";
+    hash = "sha256-NsVXztwqGhLNaM/+U18hNQoCy9T/YN16na45WceHO+Q=";
+    packages = nextcloud34Packages;
+  };
+
   # tip: get the sha with:
   # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
 }
