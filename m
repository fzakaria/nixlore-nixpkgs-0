From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstore: 0.3.0 -> 0.4.0
Date: Mon, 05 Oct 2026 03:25:04 +0000
Message-ID: <570361.patch.406d0ccb0234@nixpkgs.nixlore.dev>
In-Reply-To: <570361@nixpkgs.nixlore.dev>
References: <570361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570361/commits/406d0ccb02344710e67d86275072ddc3b0f227dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mstore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/mstore/package.nix b/pkgs/by-name/ms/mstore/package.nix
index f8bf37cfe228..10489f5b3acc 100644
--- a/pkgs/by-name/ms/mstore/package.nix
+++ b/pkgs/by-name/ms/mstore/package.nix
@@ -21,13 +21,13 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mstore";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "grimme-lab";
     repo = "mstore";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zfrxdrZ1Um52qTRNGJoqZNQuHhK3xM/mKfk0aBLrcjw=";
+    hash = "sha256-hmkjy8HFOUnRWwEFChnDrpyHzqAfwpTupWlPoKoeSX8=";
   };
 
   patches = [
