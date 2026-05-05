From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/93] brscan4: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:22 +0000
Message-ID: <516961.patch.6424aad71555@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/6424aad715554c5f541adc11c06dff537b0d3079
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brscan4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix
index 009232d7b969..da99b763a2d9 100644
--- a/pkgs/by-name/br/brscan4/package.nix
+++ b/pkgs/by-name/br/brscan4/package.nix
@@ -23,11 +23,11 @@ stdenv.mkDerivation rec {
   src =
     {
       "i686-linux" = fetchurl {
-        url = "http://download.brother.com/welcome/dlf006646/${pname}-${version}.i386.deb";
+        url = "http://download.brother.com/welcome/dlf006646/brscan4-${version}.i386.deb";
         sha256 = "sha256-ymIAg+rfSYP5uzsAM1hUYZacJ0PXmKEoljNtb0pgGMw=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://download.brother.com/welcome/dlf006645/${pname}-${version}.amd64.deb";
+        url = "https://download.brother.com/welcome/dlf006645/brscan4-${version}.amd64.deb";
         sha256 = "sha256-Gpr5456MCNpyam3g2qPo7S3aEZFMaUGR8bu7YmRY8xk=";
       };
     }
