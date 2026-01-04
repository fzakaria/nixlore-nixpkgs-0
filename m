From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeplane: 1.12.14 -> 1.12.16
Date: Sun, 04 Jan 2026 15:35:55 +0000
Message-ID: <476881.patch.1cfc666dae0c@nixpkgs.nixlore.dev>
In-Reply-To: <476881@nixpkgs.nixlore.dev>
References: <476881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476881/commits/1cfc666dae0c205179b42acffcbc202527bc7d40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeplane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeplane/package.nix b/pkgs/by-name/fr/freeplane/package.nix
index 2d91ae81ebf1..134495debe72 100644
--- a/pkgs/by-name/fr/freeplane/package.nix
+++ b/pkgs/by-name/fr/freeplane/package.nix
@@ -12,7 +12,7 @@
 
 let
   pname = "freeplane";
-  version = "1.12.14";
+  version = "1.12.16";
 
   jdk = jdk17;
   gradle = gradle_9;
@@ -21,7 +21,7 @@ let
     owner = "freeplane";
     repo = "freeplane";
     rev = "release-${version}";
-    hash = "sha256-hoQFtxJ5FghvSKSOzcf1Yt8H948Ij/r+MKifvnkUjvA=";
+    hash = "sha256-I7vp67UXoiBDxmIOlgCWk6sKOZSWHHI7A2Sdu6cl488=";
   };
 
 in
