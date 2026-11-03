From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsoap: 2.8.145 -> 2.8.146
Date: Tue, 03 Nov 2026 20:30:16 +0000
Message-ID: <582815.patch.10befdc72259@nixpkgs.nixlore.dev>
In-Reply-To: <582815@nixpkgs.nixlore.dev>
References: <582815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582815/commits/10befdc7225973f094c05eae3879dbf4d34b1eab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsoap/package.nix b/pkgs/by-name/gs/gsoap/package.nix
index 5071a6c704ea..aeafae1a73bd 100644
--- a/pkgs/by-name/gs/gsoap/package.nix
+++ b/pkgs/by-name/gs/gsoap/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsoap";
-  version = "2.8.145";
+  version = "2.8.146";
 
   src = fetchurl {
     url = "mirror://sourceforge/gsoap2/gsoap_${finalAttrs.version}.zip";
-    hash = "sha256-F2dn4kQ/NYYEgQggnZQkpxsK57omWGVYeKtRPt7B7t4=";
+    hash = "sha256-ghry7PuTyp29m9rmf6DVf5Fl+0JSu0DiPNUQ3E1J7Jg=";
   };
 
   buildInputs = [
