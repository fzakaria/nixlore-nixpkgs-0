From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psi-plus: fix stale link in meta.homepage
Date: Mon, 14 Sep 2026 05:57:39 +0000
Message-ID: <563098.patch.e46dd0e22476@nixpkgs.nixlore.dev>
In-Reply-To: <563098@nixpkgs.nixlore.dev>
References: <563098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563098/commits/e46dd0e224760af308771100c9b1ba95ce1ad598
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psi-plus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/psi-plus/package.nix b/pkgs/by-name/ps/psi-plus/package.nix
index 884c83922c32..2017bd7e1bd6 100644
--- a/pkgs/by-name/ps/psi-plus/package.nix
+++ b/pkgs/by-name/ps/psi-plus/package.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    homepage = "https://psi-plus.com";
+    homepage = "https://github.com/psi-plus/psi-plus-snapshots";
     description = "XMPP (Jabber) client based on Qt5";
     mainProgram = "psi-plus";
     maintainers = with lib.maintainers; [
