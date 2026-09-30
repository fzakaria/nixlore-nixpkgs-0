From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add libxkbcommon to libraries
Date: Wed, 30 Sep 2026 06:46:47 +0000
Message-ID: <568508.patch.83839bbf2640@nixpkgs.nixlore.dev>
In-Reply-To: <568508@nixpkgs.nixlore.dev>
References: <568508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568508/commits/83839bbf26407522540d6e682dbffc6cb6a424c8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 4b1143b8dccc..3a4f6442374e 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -18,6 +18,7 @@
   libx11,
   libxcursor,
   libxext,
+  libxkbcommon,
   libxrandr,
   libxxf86vm,
   openal,
@@ -107,6 +108,7 @@ symlinkJoin {
         libxxf86vm
         wayland
         libdecor
+        libxkbcommon
 
         udev # oshi
 
