From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/51] paperclip: pin strict native evidence retention candidate
Date: Sat, 26 Sep 2026 21:01:08 +0000
Message-ID: <567242.patch.387b928b11e5@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/387b928b11e5379b49fe3dcbaf3fd3cbb8fc0833
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the application candidate that requests 31 days of hosted evidence while keeping the qualification minimum at 30 full days. The preceding runtime source passed all 48 hosted application jobs. Independently verified 8150 Git blobs and modes, the exact archive and source NAR hashes, and unchanged dependency locks. Matching raw package/VM evidence remains mandatory.
---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 69923b869528..c1f935b2b5b7 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "078dfacdddd083f5da45ebbee1c3e91d59bfa5b8";
-    hash = "sha256-Azv5UFq6V7Y0WJg1ZyGFrdlSdApubc9j10ErJw9rM40=";
+    rev = "da988533a14575d9c7404f410ac8b56fa6319293";
+    hash = "sha256-nZ+kMLduRy7KghrgszgL+Exy8GtMBRcPQKg3QZ+4bEU=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
