From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: split man output
Date: Wed, 28 Jan 2026 16:45:28 +0000
Message-ID: <484780.patch.712da043b407@nixpkgs.nixlore.dev>
In-Reply-To: <484780@nixpkgs.nixlore.dev>
References: <484780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484780/commits/712da043b407f71734ca77809fdf18907e96234a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfsprogs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index d05b83e9280c..e976418c129a 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     "dev"
     "out"
     "doc"
+    "man"
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
