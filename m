From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: 8.2.4133.96 -> 8.3.4191.26
Date: Fri, 06 Nov 2026 05:53:06 +0000
Message-ID: <583876.patch.e9234d30b2ce@nixpkgs.nixlore.dev>
In-Reply-To: <583876@nixpkgs.nixlore.dev>
References: <583876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583876/commits/e9234d30b2ce25072b9ee69f5912cad1487bfc71
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivaldi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 9f25a5c19df4..4b79e2ada5b9 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -66,7 +66,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "8.2.4133.96";
+  version = "8.3.4191.26";
 
   suffix =
     {
@@ -79,8 +79,8 @@ stdenv.mkDerivation rec {
     url = "https://downloads.vivaldi.com/stable/vivaldi-stable_${version}-1_${suffix}.deb";
     hash =
       {
-        aarch64-linux = "sha256-KiYHDdLwFqmUN1w/npAZ8Th+Yx3Ke+SBplB21q4NjAM=";
-        x86_64-linux = "sha256-b3WAVJrdD+IQ4Hs/5iiIBTNN71uvQ3CtciUDFPD0724=";
+        aarch64-linux = "sha256-g2WmDkjV83V9WpGsbHFop3NolQmLRTnq/vrMGBkn8d4=";
+        x86_64-linux = "sha256-CZaJBI2a/K/g/cM2tIiJGjGmskfRYohPNeFl8LLfPFo=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
