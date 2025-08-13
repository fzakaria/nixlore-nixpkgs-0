From: "Matt" <mattdef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/by-name/ru/rustrland/package.nix
Date: Wed, 13 Aug 2025 22:17:34 +0000
Message-ID: <433510.patch.ebdd48489f8d@nixpkgs.nixlore.dev>
In-Reply-To: <433510@nixpkgs.nixlore.dev>
References: <433510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433510/commits/ebdd48489f8db2ed409deb802848ab7d45b29abe
X-GitHub-Login: mattdef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/ru/rustrland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustrland/package.nix b/pkgs/by-name/ru/rustrland/package.nix
index 3cd12789d1dd..a970d7426f96 100644
--- a/pkgs/by-name/ru/rustrland/package.nix
+++ b/pkgs/by-name/ru/rustrland/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustrland";
   version = "0.3.2";
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "mattdef";
     repo = "rustrland";
     tag = "v${finalAttrs.version}";
