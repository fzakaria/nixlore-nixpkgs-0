From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diebahn: add maintainer cholli
Date: Mon, 10 Nov 2025 16:18:16 +0000
Message-ID: <460392.patch.a364ae4d315c@nixpkgs.nixlore.dev>
In-Reply-To: <460392@nixpkgs.nixlore.dev>
References: <460392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460392/commits/a364ae4d315c3ca6f9a51a450ef4677ff4b2a1b7
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diebahn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/diebahn/package.nix b/pkgs/by-name/di/diebahn/package.nix
index de786e22b984..18e14e4dcfb6 100644
--- a/pkgs/by-name/di/diebahn/package.nix
+++ b/pkgs/by-name/di/diebahn/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       dotlambda
       lilacious
+      cholli
     ];
     teams = [ lib.teams.gnome-circle ];
   };
