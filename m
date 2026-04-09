From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] ir-standard-fonts: migrate from rev to tag
Date: Thu, 09 Apr 2026 16:40:52 +0000
Message-ID: <508358.patch.b3d1f43ba131@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/b3d1f43ba13143e1cb1fce1b509807274814e108
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ir-standard-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/ir-standard-fonts/package.nix b/pkgs/by-name/ir/ir-standard-fonts/package.nix
index 3d826789ca1a..66443ef80af9 100644
--- a/pkgs/by-name/ir/ir-standard-fonts/package.nix
+++ b/pkgs/by-name/ir/ir-standard-fonts/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "molaeiali";
     repo = "ir-standard-fonts";
-    rev = version;
+    tag = version;
     hash = "sha256-o1d8SBX3nf7g6Gh4OP+JRS+LNrHTQOIiHhW3VNCkDV0=";
   };
 
