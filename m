From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] letterpress: drop maintainership
Date: Tue, 09 Dec 2025 14:46:37 +0000
Message-ID: <469306.patch.104ae29f2aad@nixpkgs.nixlore.dev>
In-Reply-To: <469306@nixpkgs.nixlore.dev>
References: <469306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469306/commits/104ae29f2aadda3a2b19363e0e3bf5e6609ce84f
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/letterpress/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/letterpress/package.nix b/pkgs/by-name/le/letterpress/package.nix
index 89092dd68145..1b8aee44ddbc 100644
--- a/pkgs/by-name/le/letterpress/package.nix
+++ b/pkgs/by-name/le/letterpress/package.nix
@@ -73,7 +73,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://apps.gnome.org/Letterpress/";
     changelog = "https://gitlab.gnome.org/World/Letterpress/-/releases/${version}";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.dawidd6 ];
+    maintainers = [ ];
     teams = [ teams.gnome-circle ];
     platforms = platforms.linux;
     mainProgram = "letterpress";
