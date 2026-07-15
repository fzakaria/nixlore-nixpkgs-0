From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bicgl: fix version scheme
Date: Wed, 15 Jul 2026 23:58:38 +0000
Message-ID: <542408.patch.89244cc2bbaf@nixpkgs.nixlore.dev>
In-Reply-To: <542408@nixpkgs.nixlore.dev>
References: <542408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542408/commits/89244cc2bbaf47b29be4573aef7d1ec69271d3aa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicgl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bicgl/package.nix b/pkgs/by-name/bi/bicgl/package.nix
index b8bd56e83072..8264f84440df 100644
--- a/pkgs/by-name/bi/bicgl/package.nix
+++ b/pkgs/by-name/bi/bicgl/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "bicgl";
-  version = "unstable-2018-04-06";
+  version = "1.3.60-unstable-2018-04-06";
 
   owner = "BIC-MNI";
 
