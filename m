From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hstr: 3.2 -> 3.3
Date: Mon, 16 Nov 2026 20:56:17 +0000
Message-ID: <589170.patch.b978ed7ba979@nixpkgs.nixlore.dev>
In-Reply-To: <589170@nixpkgs.nixlore.dev>
References: <589170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589170/commits/b978ed7ba979421b47185a5a69dcff9581f913a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hs/hstr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hs/hstr/package.nix b/pkgs/by-name/hs/hstr/package.nix
index 354a90f0afdb..58a39f71011c 100644
--- a/pkgs/by-name/hs/hstr/package.nix
+++ b/pkgs/by-name/hs/hstr/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hstr";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchFromGitHub {
     owner = "dvorka";
     repo = "hstr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c+YUpry96OGJ7nmBw180W2r0z4EBd2Cl3SyOQrNxP+o=";
+    hash = "sha256-kjTFZTvHX6snftKSqx6Kt5TLk+r2nK7ZaxrZoKVdjm0=";
   };
 
   nativeBuildInputs = [
