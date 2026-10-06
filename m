From: "Ivan Filipenkov" <fox@vanutp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add libxi
Date: Tue, 06 Oct 2026 22:18:33 +0000
Message-ID: <571087.patch.9405302d39a1@nixpkgs.nixlore.dev>
In-Reply-To: <571087@nixpkgs.nixlore.dev>
References: <571087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571087/commits/9405302d39a183a885067cd60097d7f941aa7c6c
X-GitHub-Login: vanutp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for cursor capture on 26.3+ in X11 mode
---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 3a4f6442374e..9b03513ce929 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -18,6 +18,7 @@
   libx11,
   libxcursor,
   libxext,
+  libxi,
   libxkbcommon,
   libxrandr,
   libxxf86vm,
@@ -109,6 +110,7 @@ symlinkJoin {
         wayland
         libdecor
         libxkbcommon
+        libxi
 
         udev # oshi
 
