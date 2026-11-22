From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secrethound: 1.3.0 -> 1.3.3
Date: Sun, 22 Nov 2026 02:57:09 +0000
Message-ID: <591569.patch.31bee4d3593c@nixpkgs.nixlore.dev>
In-Reply-To: <591569@nixpkgs.nixlore.dev>
References: <591569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591569/commits/31bee4d3593cd89783a093a8f483529cccd92b6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secrethound/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secrethound/package.nix b/pkgs/by-name/se/secrethound/package.nix
index 293bd2d84aee..4a7dde7a22c3 100644
--- a/pkgs/by-name/se/secrethound/package.nix
+++ b/pkgs/by-name/se/secrethound/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "secrethound";
-  version = "1.3.0";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "rafabd1";
     repo = "SecretHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wTed0dJNhh8LpTYN/R6uyuWPyuHGAJdnR8Sbv+UPV5c=";
+    hash = "sha256-/P1EgmFch8AMCXuLshZ8HON4q0aaKxKaJRscvRLUm/w=";
   };
 
   vendorHash = "sha256-Gpbz7Cc6CyQDd3BaNfVIVKL36W/u+sM5g7dJ0Ey+6y8=";
