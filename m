From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kent: 468 -> 486
Date: Sun, 31 Aug 2025 14:58:38 +0000
Message-ID: <438937.patch.270707595b87@nixpkgs.nixlore.dev>
In-Reply-To: <438937@nixpkgs.nixlore.dev>
References: <438937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438937/commits/270707595b87aeff54b09e59f93473d4fe0ccad8
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ucscGenomeBrowser/kent/releases/tag/v486_base
---
 pkgs/by-name/ke/kent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kent/package.nix b/pkgs/by-name/ke/kent/package.nix
index 7a8861dd4c2e..841d87548e18 100644
--- a/pkgs/by-name/ke/kent/package.nix
+++ b/pkgs/by-name/ke/kent/package.nix
@@ -18,13 +18,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "kent";
-  version = "468";
+  version = "486";
 
   src = fetchFromGitHub {
     owner = "ucscGenomeBrowser";
     repo = "kent";
     rev = "v${version}_base";
-    hash = "sha256-OM/noraW2X8WV5wqWEFiI5/JPOBmsp0fTeDdcZoXxAA=";
+    hash = "sha256-NffQ04+5rMtG/VI7YFK4Ff39DDhdh9Wlc0i1iVbg8Js=";
   };
 
   buildInputs = [
