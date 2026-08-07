From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] openbrf: fix version date
Date: Fri, 07 Aug 2026 01:26:26 +0000
Message-ID: <550063.patch.d4903b439d6e@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/d4903b439d6e17fc9d7fda6e03c1ec87f5a70c7b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cfcohen/openbrf/commit/4bdc66e38def5e5184f5379c84a7558b7484c70a was made at 2016-11-03
---
 pkgs/by-name/op/openbrf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbrf/package.nix b/pkgs/by-name/op/openbrf/package.nix
index cd881f745853..27f1b674dbd8 100644
--- a/pkgs/by-name/op/openbrf/package.nix
+++ b/pkgs/by-name/op/openbrf/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "openbrf";
-  version = "unstable-2016-01-09";
+  version = "unstable-2016-11-03";
 
   src = fetchFromGitHub {
     owner = "cfcohen";
