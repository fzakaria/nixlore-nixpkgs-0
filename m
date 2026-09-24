From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: 1.29.1 -> 1.30
Date: Thu, 24 Sep 2026 15:43:13 +0000
Message-ID: <566551.patch.efb9f61721ba@nixpkgs.nixlore.dev>
In-Reply-To: <566551@nixpkgs.nixlore.dev>
References: <566551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566551/commits/efb9f61721bac901d498c35526bc4381ad752cb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index e578a68c8e94..969c1e0d2700 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -57,13 +57,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "crun";
-  version = "1.29.1";
+  version = "1.30";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "crun";
     tag = finalAttrs.version;
-    hash = "sha256-KmwkiExekHozW84dmkcC8OW8AP11Fsqj2t/n+ZGXpB4=";
+    hash = "sha256-MpckXLN6ZI2iICD4OeZpYoyRmAxA3QDgrUt+gU2S3Bo=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
