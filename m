From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] doona: fix version date
Date: Fri, 07 Aug 2026 01:25:59 +0000
Message-ID: <550063.patch.faa60cd61abd@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/faa60cd61abd8548ff6647ef770d2f342efb5f6c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wireghoul/doona/commit/master was made at 2022-02-17
---
 pkgs/by-name/do/doona/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doona/package.nix b/pkgs/by-name/do/doona/package.nix
index 24ee22f557e7..9f621dba14a1 100644
--- a/pkgs/by-name/do/doona/package.nix
+++ b/pkgs/by-name/do/doona/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doona";
-  version = "0-unstable-2019-03-08";
+  version = "0-unstable-2022-02-17";
 
   src = fetchFromGitHub {
     owner = "wireghoul";
