From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipopt: adopt
Date: Tue, 16 Sep 2025 07:51:08 +0000
Message-ID: <443362.patch.42379efbd4a6@nixpkgs.nixlore.dev>
In-Reply-To: <443362@nixpkgs.nixlore.dev>
References: <443362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443362/commits/42379efbd4a69f6ec7a664b24ec02c77b7ab177b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qbisicwate <84267544+qbisi@users.noreply.github.com>
---
 pkgs/by-name/ip/ipopt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
index e97d3d11192a..547f8365f6e4 100644
--- a/pkgs/by-name/ip/ipopt/package.nix
+++ b/pkgs/by-name/ip/ipopt/package.nix
@@ -70,6 +70,9 @@ stdenv.mkDerivation rec {
     homepage = "https://projects.coin-or.org/Ipopt";
     license = lib.licenses.epl10;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nim65s
+      qbisi
+    ];
   };
 }
