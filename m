From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunibreak: 7.0 -> 8_0_1
Date: Tue, 15 Sep 2026 10:18:35 +0000
Message-ID: <563533.patch.00ce37199d74@nixpkgs.nixlore.dev>
In-Reply-To: <563533@nixpkgs.nixlore.dev>
References: <563533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563533/commits/00ce37199d7476cd6dfc3b59a4cb0b42f05e516a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libunibreak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
index 5ad9b09d6aaf..26cf0a921a24 100644
--- a/pkgs/by-name/li/libunibreak/package.nix
+++ b/pkgs/by-name/li/libunibreak/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunibreak";
-  version = "7.0";
+  version = "8_0_1";
 
   src =
     let
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "adah1972";
       repo = "libunibreak";
       tag = "libunibreak_${rev_version}";
-      hash = "sha256-J+/L5pFudppf0l0Gk/6/Rwz5I59p9Aw11cUEPRPGP/8=";
+      hash = "sha256-CjwdIuh2X4dLgSdGrMtnqZPPzOj59We+TI/WJ3bntrY=";
     };
 
   nativeBuildInputs = [ autoreconfHook ];
