From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: update homepage
Date: Thu, 25 Dec 2025 05:04:01 +0000
Message-ID: <474012.patch.0f0a9432ce68@nixpkgs.nixlore.dev>
In-Reply-To: <474012@nixpkgs.nixlore.dev>
References: <474012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474012/commits/0f0a9432ce685e5b58aa77250c0ec63d762ce03c
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Freedesktop page says "This page has been obsoleted and replaced. All
the new contents are on the new website: https://systemd.io/."
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 071d67509065..4831c9cffd93 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -1016,7 +1016,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    homepage = "https://www.freedesktop.org/wiki/Software/systemd/";
+    homepage = "https://systemd.io";
     description = "System and service manager for Linux";
     longDescription = ''
       systemd is a suite of basic building blocks for a Linux system. It
