From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adslib: unstable-2020-08-28 -> 0-unstable-2021-11-07
Date: Fri, 30 Jan 2026 08:47:08 +0000
Message-ID: <485257.patch.52170307fc4b@nixpkgs.nixlore.dev>
In-Reply-To: <485257@nixpkgs.nixlore.dev>
References: <485257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485257/commits/52170307fc4bc68126c3ad21a9b58b6c36b4b214
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adslib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
index 06a77027786b..f29815505912 100644
--- a/pkgs/by-name/ad/adslib/package.nix
+++ b/pkgs/by-name/ad/adslib/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "adslib";
-  version = "unstable-2020-08-28";
+  version = "0-unstable-2021-11-07";
 
   src = fetchFromGitHub {
     owner = "stlehmann";
     repo = "ADS";
-    rev = "c457b60d61d73325837ca50be2cc997c4792d481";
-    sha256 = "11r86xa8fr4z957hd0abn8x7182nz30a198d02y7gzpbhpi3z43k";
+    rev = "a894d4512a51f3ada026efbf9553e75ba9351e2e";
+    sha256 = "SEh4yneTM1dfbWRdWlb5gP/uSeoOeE3g7g/rJWSTba8=";
   };
 
   installPhase = ''
