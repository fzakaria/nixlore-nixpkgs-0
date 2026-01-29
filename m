From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mob: 5.4.0 -> 5.4.2
Date: Thu, 29 Jan 2026 04:17:11 +0000
Message-ID: <484962.patch.dee34ff5eceb@nixpkgs.nixlore.dev>
In-Reply-To: <484962@nixpkgs.nixlore.dev>
References: <484962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484962/commits/dee34ff5eceb2bd417a9d8e01fb37bba79a65e1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mob/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mob/package.nix b/pkgs/by-name/mo/mob/package.nix
index fb86b4e7db9d..09ffdc666534 100644
--- a/pkgs/by-name/mo/mob/package.nix
+++ b/pkgs/by-name/mo/mob/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "mob";
-  version = "5.4.0";
+  version = "5.4.2";
 
   src = fetchFromGitHub {
     owner = "remotemobprogramming";
     repo = "mob";
     rev = "v${version}";
-    hash = "sha256-OTKlasXswrZPfhdHD6tJt8z/e+BbgWa9LrKYhMbG/N4=";
+    hash = "sha256-zb2/uTFlzaR0AFElsYSjwYP2H4p05fDLK02A3awzIFY=";
   };
 
   vendorHash = null;
