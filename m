From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] sympow: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:19 +0000
Message-ID: <568021.patch.0ab73e1b4cfb@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/0ab73e1b4cfb69414fdacc98bb4b499a6a591080
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sympow/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sympow/package.nix b/pkgs/by-name/sy/sympow/package.nix
index 862bdfd5a74a..89a4e0bc8456 100644
--- a/pkgs/by-name/sy/sympow/package.nix
+++ b/pkgs/by-name/sy/sympow/package.nix
@@ -74,10 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Compute special values of symmetric power elliptic curve L-functions";
     homepage = "https://gitlab.com/rezozer/forks/sympow";
     mainProgram = "sympow";
-    license = {
+    license = lib.licenses.mkLicense {
       shortName = "sympow";
       fullName = "Custom, BSD-like. See COPYING file.";
-      free = true;
     };
     teams = [ lib.teams.sage ];
     platforms = lib.platforms.unix;
