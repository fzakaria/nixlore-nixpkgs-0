From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] gvolicon: fix version date
Date: Fri, 07 Aug 2026 01:26:02 +0000
Message-ID: <550063.patch.0116450ad820@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/0116450ad8206f26e6e97dee2b4013014a1fdddd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Hjdskes/gvolicon/commit/0d65a396ba11f519d5785c37fec3e9a816217a07 was made at 2016-06-16
---
 pkgs/by-name/gv/gvolicon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvolicon/package.nix b/pkgs/by-name/gv/gvolicon/package.nix
index e901fe06216a..b1762f933d94 100644
--- a/pkgs/by-name/gv/gvolicon/package.nix
+++ b/pkgs/by-name/gv/gvolicon/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "gvolicon";
-  version = "0-unstable-2014-04-28";
+  version = "0-unstable-2016-06-16";
 
   src = fetchFromGitHub {
     owner = "Hjdskes";
