From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sony-dump: fix version scheme
Date: Fri, 07 Aug 2026 00:37:19 +0000
Message-ID: <550053.patch.b71f6354b67d@nixpkgs.nixlore.dev>
In-Reply-To: <550053@nixpkgs.nixlore.dev>
References: <550053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550053/commits/b71f6354b67df555fc4506de0b63d1453de5a755
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sony-dump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sony-dump/package.nix b/pkgs/by-name/so/sony-dump/package.nix
index d4ae1391dff2..e03733258208 100644
--- a/pkgs/by-name/so/sony-dump/package.nix
+++ b/pkgs/by-name/so/sony-dump/package.nix
@@ -6,7 +6,7 @@
 }:
 stdenv.mkDerivation {
   pname = "sony-dump";
-  version = "0-unstable-2019-11-3";
+  version = "0-unstable-2019-11-03";
 
   src = fetchFromGitHub {
     owner = "munjeni";
