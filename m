From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merve: 1.0.1 -> 1.1.3
Date: Wed, 25 Feb 2026 20:41:15 +0000
Message-ID: <494147.patch.73c09248b0bd@nixpkgs.nixlore.dev>
In-Reply-To: <494147@nixpkgs.nixlore.dev>
References: <494147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494147/commits/73c09248b0bd95299207839f72ef7d0c6003ed80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/merve/package.nix b/pkgs/by-name/me/merve/package.nix
index 64b60cf0b55f..ac2fa9cd0ede 100644
--- a/pkgs/by-name/me/merve/package.nix
+++ b/pkgs/by-name/me/merve/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "merve";
-  version = "1.0.1";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "merve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IqUpvnrbnsXlI//xRLbcseMFVLQrwdDCyW1oud3+Ekk=";
+    hash = "sha256-pooaNUdrzFqUvJJ8abhGnPMViu/rs3wNuDLC74spb6Y=";
   };
 
   doCheck = true;
