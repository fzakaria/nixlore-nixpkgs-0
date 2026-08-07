From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] fasd: fix version date
Date: Fri, 07 Aug 2026 01:26:30 +0000
Message-ID: <550063.patch.01728fc006b9@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/01728fc006b9006a9ad33e397e4c5b6dba893b47
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/clvv/fasd/commit/90b531a5daaa545c74c7d98974b54cbdb92659fc was made at 2015-11-06
---
 pkgs/by-name/fa/fasd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fasd/package.nix b/pkgs/by-name/fa/fasd/package.nix
index e11cf4f11ea3..332e7593477f 100644
--- a/pkgs/by-name/fa/fasd/package.nix
+++ b/pkgs/by-name/fa/fasd/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "fasd";
-  version = "unstable-2016-08-11";
+  version = "unstable-2015-11-06";
 
   src = fetchFromGitHub {
     owner = "clvv";
