From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] wemux: fix version date
Date: Fri, 07 Aug 2026 01:25:53 +0000
Message-ID: <550063.patch.06f4ed3894e5@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/06f4ed3894e52ad633d592762ef5b5a3aec074be
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zolrath/wemux/commit/01c6541f8deceff372711241db2a13f21c4b210c was made at 2015-08-22
---
 pkgs/by-name/we/wemux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wemux/package.nix b/pkgs/by-name/we/wemux/package.nix
index 8c3e5b8f6465..0bd51bb0771f 100644
--- a/pkgs/by-name/we/wemux/package.nix
+++ b/pkgs/by-name/we/wemux/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "wemux";
-  version = "unstable-2021-04-16";
+  version = "unstable-2015-08-22";
 
   src = fetchFromGitHub {
     owner = "zolrath";
