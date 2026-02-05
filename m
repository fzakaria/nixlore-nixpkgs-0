From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] ctags: add mattpolzin as maintainer
Date: Thu, 05 Feb 2026 16:52:22 +0000
Message-ID: <487343.patch.9181ce513888@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/9181ce513888585fbc2c3f9c4d94e69372449f18
X-GitHub-Login: wentasah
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
