From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade: 3.3.0 -> 3.3.1
Date: Sat, 14 Nov 2026 22:00:27 +0000
Message-ID: <588372.patch.7313c25ccb46@nixpkgs.nixlore.dev>
In-Reply-To: <588372@nixpkgs.nixlore.dev>
References: <588372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588372/commits/7313c25ccb46d8094e89a87df924394b8f78306f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index 6e79c5b6711f..152c70a86d4a 100644
--- a/pkgs/by-name/sl/slade/package.nix
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slade";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
     tag = finalAttrs.version;
-    hash = "sha256-keh3dkgUovNwMyQRJvrMN2iZSBGrwKSsdeNbxaZQiE8=";
+    hash = "sha256-z8fkNtqts/RVSjsQKX5YGtmDSt8TZw7QXagME1/MgiU=";
   };
 
   patches = [ ./remove-fetchcontent.patch ];
