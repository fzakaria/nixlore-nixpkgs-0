From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpreplay: 4.6.1 -> 4.6.4
Date: Mon, 26 Oct 2026 03:14:45 +0000
Message-ID: <579068.patch.030ca4646a8f@nixpkgs.nixlore.dev>
In-Reply-To: <579068@nixpkgs.nixlore.dev>
References: <579068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579068/commits/030ca4646a8f58e090396a0983d86e868e1b0730
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcpreplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcpreplay/package.nix b/pkgs/by-name/tc/tcpreplay/package.nix
index a56c250c78b2..734621a117ab 100644
--- a/pkgs/by-name/tc/tcpreplay/package.nix
+++ b/pkgs/by-name/tc/tcpreplay/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcpreplay";
-  version = "4.6.1";
+  version = "4.6.4";
 
   src = fetchurl {
     url = "https://github.com/appneta/tcpreplay/releases/download/v${finalAttrs.version}/tcpreplay-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-zDZCgWBz+x2Ws68230+2bBH1I9pCf5W3sMTJneqlOvs=";
+    sha256 = "sha256-LO5X1xd/pQ9W3UFPtmbZE1NT1tndWXETeJZtjhJdQAg=";
   };
 
   buildInputs = [ libpcap ];
