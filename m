From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] lguf-brightness: fix version date
Date: Fri, 07 Aug 2026 01:26:17 +0000
Message-ID: <550063.patch.64c7b80fb26b@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/64c7b80fb26bf38514e2d87671593d6c50aa4626
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/periklis/lguf-brightness/commit/fcb2bc1738d55c83b6395c24edc27267a520a725 was made at 2019-02-11
---
 pkgs/by-name/lg/lguf-brightness/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lg/lguf-brightness/package.nix b/pkgs/by-name/lg/lguf-brightness/package.nix
index 1dcdcf634172..c4c772d70262 100644
--- a/pkgs/by-name/lg/lguf-brightness/package.nix
+++ b/pkgs/by-name/lg/lguf-brightness/package.nix
@@ -10,7 +10,7 @@
 stdenv.mkDerivation {
   pname = "lguf-brightness";
 
-  version = "unstable-2018-02-11";
+  version = "unstable-2019-02-11";
 
   src = fetchFromGitHub {
     owner = "periklis";
