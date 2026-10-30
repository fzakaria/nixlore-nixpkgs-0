From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-contrib.inactive-windows-transparency: 1.11 -> 1.12
Date: Fri, 30 Oct 2026 22:50:15 +0000
Message-ID: <581171.patch.c55f6fe23418@nixpkgs.nixlore.dev>
In-Reply-To: <581171@nixpkgs.nixlore.dev>
References: <581171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581171/commits/c55f6fe23418d8d965983772c2117aff4021e8f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sway-contrib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sway-contrib/default.nix b/pkgs/applications/misc/sway-contrib/default.nix
index 3820935a9b67..c82054c5de05 100644
--- a/pkgs/applications/misc/sway-contrib/default.nix
+++ b/pkgs/applications/misc/sway-contrib/default.nix
@@ -18,12 +18,12 @@
 }:
 
 let
-  version = "1.11";
+  version = "1.12";
   src = fetchFromGitHub {
     owner = "OctopusET";
     repo = "sway-contrib";
     tag = version;
-    hash = "sha256-/gWL0hA8hDjpK5YJxuZqmvo0zuVRQkhAkgHlI4JzNP8=";
+    hash = "sha256-wEH5HwkNc1R52QhNerFixvRj9GwS7nZSWixD1ubKdMA=";
   };
 
   meta = {
