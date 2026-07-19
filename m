From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpreplay: 4.5.2 -> 4.6.1
Date: Sun, 19 Jul 2026 19:02:01 +0000
Message-ID: <543588.patch.c66100fd1315@nixpkgs.nixlore.dev>
In-Reply-To: <543588@nixpkgs.nixlore.dev>
References: <543588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543588/commits/c66100fd1315bcd61ce4af19f51e849e50ef8452
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcpreplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcpreplay/package.nix b/pkgs/by-name/tc/tcpreplay/package.nix
index f75218d2b36d..a56c250c78b2 100644
--- a/pkgs/by-name/tc/tcpreplay/package.nix
+++ b/pkgs/by-name/tc/tcpreplay/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcpreplay";
-  version = "4.5.2";
+  version = "4.6.1";
 
   src = fetchurl {
     url = "https://github.com/appneta/tcpreplay/releases/download/v${finalAttrs.version}/tcpreplay-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-zP87spRpoEzMIO0LUY4+Q8Sntah2M52UNb/Z23/l0PE=";
+    sha256 = "sha256-zDZCgWBz+x2Ws68230+2bBH1I9pCf5W3sMTJneqlOvs=";
   };
 
   buildInputs = [ libpcap ];
