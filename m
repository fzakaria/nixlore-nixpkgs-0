From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] transgui: add pbsds to maintainers
Date: Fri, 13 Nov 2026 08:04:51 +0000
Message-ID: <587553.patch.864f416ba116@nixpkgs.nixlore.dev>
In-Reply-To: <587553@nixpkgs.nixlore.dev>
References: <587553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587553/commits/864f416ba116f2e9217f3dd76a9721e62030c20f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transgui/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/transgui/package.nix b/pkgs/by-name/tr/transgui/package.nix
index 5427785190a3..fa477b1c786b 100644
--- a/pkgs/by-name/tr/transgui/package.nix
+++ b/pkgs/by-name/tr/transgui/package.nix
@@ -111,7 +111,10 @@ stdenv.mkDerivation rec {
     description = "Cross platform front-end for the Transmission BitTorrent client";
     homepage = "https://sourceforge.net/p/transgui";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ramkromberg ];
+    maintainers = with lib.maintainers; [
+      pbsds
+      ramkromberg
+    ];
     mainProgram = "transgui";
     platforms = [
       "x86_64-linux"
