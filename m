From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxtools: 2.0.3 -> 3.0.3
Date: Fri, 24 Oct 2025 01:59:23 +0000
Message-ID: <455103.patch.3a2cb3f865d1@nixpkgs.nixlore.dev>
In-Reply-To: <455103@nixpkgs.nixlore.dev>
References: <455103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455103/commits/3a2cb3f865d12c2bd14f39ffaa7cd81645e16a35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ox/oxtools/package.nix b/pkgs/by-name/ox/oxtools/package.nix
index 171640eaf83c..a2f125cc1bf1 100644
--- a/pkgs/by-name/ox/oxtools/package.nix
+++ b/pkgs/by-name/ox/oxtools/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "0xtools";
-  version = "2.0.3";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "tanelpoder";
     repo = "0xtools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QWH3sKYFiEWuexZkMlyWQPHmKJpcaiWI5szhdx5yKtM=";
+    hash = "sha256-mHd4NFp+QB+TTBLeuEeJVdgQ2r8CM4CfZC515t/3u94=";
   };
 
   postPatch = ''
