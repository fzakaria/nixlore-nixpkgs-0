From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] labymod-launcher: 3.2.2 -> 3.2.4
Date: Thu, 10 Dec 2026 17:36:26 +0000
Message-ID: <600436.patch.a61cf39ca7d0@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/a61cf39ca7d0292b3891a8466db367c6ad4f0c06
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labymod-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index 975d031b8777..f4d03b178b41 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "labymod-launcher";
-  version = "3.2.2";
+  version = "3.2.4";
   src = fetchurl {
     name = "labymod-launcher";
     url = "https://releases.r2.labymod.net/launcher/stable/linux/x64/LabyMod%20Launcher-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-bwr6dNovZnsNpp4uZ15ofuxmvmUwo0LcBqV0ZFvamGI=";
+    hash = "sha256-u7OPjCiDx3VxhsauNvzWLXAb5oLrl2bRKWS4g2GJJ+U=";
   };
 
   extraInstallCommands = ''
