From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: 6.0.5 -> 6.0.6
Date: Mon, 26 Oct 2026 14:39:55 +0000
Message-ID: <579252.patch.750537818ad9@nixpkgs.nixlore.dev>
In-Reply-To: <579252@nixpkgs.nixlore.dev>
References: <579252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579252/commits/750537818ad91792c637afdff44fe9abe82624db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuplot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index 80e87532a592..b03fd7e8b9b1 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -37,11 +37,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnuplot";
-  version = "6.0.5";
+  version = "6.0.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/gnuplot/gnuplot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cyN/N/AzBtaL+uEzqaUNXpNBOE4ZjVqzfuypq1NN7tg=";
+    hash = "sha256-nTnYSZyVM1UBRAkjdarEW6i/DBjJzuUIl/5BG22TAE4=";
   };
 
   nativeBuildInputs = [
