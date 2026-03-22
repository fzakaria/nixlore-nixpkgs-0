From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libskk: 1.1.0 -> 1.1.1
Date: Sun, 22 Mar 2026 07:14:30 +0000
Message-ID: <502129.patch.89e1fa734e5a@nixpkgs.nixlore.dev>
In-Reply-To: <502129@nixpkgs.nixlore.dev>
References: <502129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502129/commits/89e1fa734e5ac2b84f96b65c4c82a492ad3c6795
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libskk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libskk/package.nix b/pkgs/by-name/li/libskk/package.nix
index 90fa81c8b875..269dc8450cc7 100644
--- a/pkgs/by-name/li/libskk/package.nix
+++ b/pkgs/by-name/li/libskk/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libskk";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "ueno";
     repo = "libskk";
     tag = finalAttrs.version;
-    hash = "sha256-Dciz5VeflaX2eYt1B90NpgLKNtCHY/CDabuCx+T/SS0=";
+    hash = "sha256-GMMPh0GHYVW/aLTVEX8Z2TNk5Tq1Nh8EirGw5TvXTnQ=";
   };
 
   env = {
