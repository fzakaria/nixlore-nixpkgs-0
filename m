From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chez-racket: fix version
Date: Tue, 28 Jul 2026 23:47:41 +0000
Message-ID: <546879.patch.40b3c8b734fc@nixpkgs.nixlore.dev>
In-Reply-To: <546879@nixpkgs.nixlore.dev>
References: <546879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546879/commits/40b3c8b734fce5688bc192888d1b66236872482f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chez-racket/shared.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chez-racket/shared.nix b/pkgs/by-name/ch/chez-racket/shared.nix
index fc7b9f2f9051..a52d1ea11192 100644
--- a/pkgs/by-name/ch/chez-racket/shared.nix
+++ b/pkgs/by-name/ch/chez-racket/shared.nix
@@ -16,7 +16,7 @@ args:
 stdenv.mkDerivation (
   args
   // {
-    version = "unstable-2021-12-11";
+    version = "8.3-unstable-2021-12-11";
 
     src = fetchFromGitHub {
       owner = "racket";
