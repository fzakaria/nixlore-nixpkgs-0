From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctags: add mattpolzin as maintainer
Date: Wed, 09 Dec 2026 03:42:10 +0000
Message-ID: <599685.patch.9181ce513888@nixpkgs.nixlore.dev>
In-Reply-To: <599685@nixpkgs.nixlore.dev>
References: <599685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599685/commits/9181ce513888585fbc2c3f9c4d94e69372449f18
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctags/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ct/ctags/package.nix b/pkgs/by-name/ct/ctags/package.nix
index 445cb77b1931..691c58ea86b0 100644
--- a/pkgs/by-name/ct/ctags/package.nix
+++ b/pkgs/by-name/ct/ctags/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://ctags.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.mattpolzin ];
     platforms = lib.platforms.unix;
 
     # So that Exuberant ctags is preferred over emacs's ctags
