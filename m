From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/93] brscan5: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:23 +0000
Message-ID: <516961.patch.f93930250e35@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/f93930250e355b270fe867a7ffafe49fa421ab85
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brscan5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brscan5/package.nix b/pkgs/by-name/br/brscan5/package.nix
index 688d12caa454..ecd5191801a6 100644
--- a/pkgs/by-name/br/brscan5/package.nix
+++ b/pkgs/by-name/br/brscan5/package.nix
@@ -26,11 +26,11 @@ stdenv.mkDerivation rec {
   src =
     {
       "i686-linux" = fetchurl {
-        url = "https://download.brother.com/welcome/dlf104034/${pname}-${version}.i386.deb";
+        url = "https://download.brother.com/welcome/dlf104034/brscan5-${version}.i386.deb";
         hash = "sha256-BgS64vwsKESJBDz9H2MDwcGiresROSNFP1b+7+zlE5c=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://download.brother.com/welcome/dlf104033/${pname}-${version}.amd64.deb";
+        url = "https://download.brother.com/welcome/dlf104033/brscan5-${version}.amd64.deb";
         hash = "sha256-0UMbXMBlyiZI90WG5FWEP2mIZEBsxXd11dtgtyuSDnY=";
       };
     }
