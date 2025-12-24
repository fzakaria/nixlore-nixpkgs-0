From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmidiarp: 0.7.1 -> 0.7.5
Date: Wed, 24 Dec 2025 00:37:17 +0000
Message-ID: <473721.patch.df7d88659546@nixpkgs.nixlore.dev>
In-Reply-To: <473721@nixpkgs.nixlore.dev>
References: <473721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473721/commits/df7d886595462ba1de1030126072b6683388280b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmidiarp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qm/qmidiarp/package.nix b/pkgs/by-name/qm/qmidiarp/package.nix
index c41f3f60c2a2..f4f01cebfa84 100644
--- a/pkgs/by-name/qm/qmidiarp/package.nix
+++ b/pkgs/by-name/qm/qmidiarp/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmidiarp";
-  version = "0.7.1";
+  version = "0.7.5";
 
   src = fetchgit {
     url = "https://git.code.sf.net/p/qmidiarp/code";
-    sha256 = "sha256-xTDI1QtgOOMexzFKvYWhlfpXv8uXaoD4o+G6XF8/Cw8=";
+    sha256 = "sha256-Gf5lhP50ojLv4BANJ9/zDXNvboXY2EiCY1UaId+1TSw=";
     rev = "qmidiarp-${finalAttrs.version}";
   };
 
