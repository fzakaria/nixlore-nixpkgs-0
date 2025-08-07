From: "Eduardo Maia" <emaiax@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: fix pname
Date: Thu, 07 Aug 2025 22:09:31 +0000
Message-ID: <431857.patch.4a41f563b324@nixpkgs.nixlore.dev>
In-Reply-To: <431857@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857/commits/4a41f563b3240f66dece53ac5adacfbf883475e7
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index c80f1fa3d25e..a03702eae3e4 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -40,7 +40,7 @@ in
   commandLineArgs = finalCommandLineArgs;
 
   version = "1.3.9";
-  pname = "cursor";
+  pname = "code-cursor";
 
   # You can find the current VSCode version in the About dialog:
   # workbench.action.showAboutDialog (Help: About)
