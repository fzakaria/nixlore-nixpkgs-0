From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: update homepage
Date: Thu, 25 Dec 2025 07:38:27 +0000
Message-ID: <474025.patch.e5d21f0a4611@nixpkgs.nixlore.dev>
In-Reply-To: <474025@nixpkgs.nixlore.dev>
References: <474025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474025/commits/e5d21f0a461115a7dc4d3ab84ab51b6dee5c41f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Freedesktop page says "This page has been obsoleted and replaced. All
the new contents are on the new website: https://systemd.io/."

(cherry picked from commit 0f0a9432ce685e5b58aa77250c0ec63d762ce03c)
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a0d654c1a4cd..49710f5123c5 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -1015,7 +1015,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    homepage = "https://www.freedesktop.org/wiki/Software/systemd/";
+    homepage = "https://systemd.io";
     description = "System and service manager for Linux";
     longDescription = ''
       systemd is a suite of basic building blocks for a Linux system. It
