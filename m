From: "Nathan Gill" <n@ngill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unnethack: add maintainer olduser101
Date: Fri, 13 Nov 2026 21:22:46 +0000
Message-ID: <587847.patch.826406dae82f@nixpkgs.nixlore.dev>
In-Reply-To: <587847@nixpkgs.nixlore.dev>
References: <587847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587847/commits/826406dae82f60290982bedd1945d902f2013ae5
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unnethack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index c53a4a0fbea0..0e1596765400 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -83,6 +83,6 @@ stdenv.mkDerivation {
       publicDomain
     ];
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ olduser101 ];
   };
 }
