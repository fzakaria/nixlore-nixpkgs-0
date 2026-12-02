From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pshs: 0.4.4 -> 0.4.5
Date: Wed, 02 Dec 2026 15:23:51 +0000
Message-ID: <596667.patch.9d56a537f782@nixpkgs.nixlore.dev>
In-Reply-To: <596667@nixpkgs.nixlore.dev>
References: <596667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596667/commits/9d56a537f78257b3f0d300b792a757a58ee28b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
index fa9634d1951c..6d2fd242ac99 100644
--- a/pkgs/by-name/ps/pshs/package.nix
+++ b/pkgs/by-name/ps/pshs/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pshs";
-  version = "0.4.4";
+  version = "0.4.5";
 
   src = fetchFromGitHub {
     owner = "gentoo";
     repo = "pshs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yxcBKDJF+/OHLQtT7LGhdwnllS+WRuMJ6apeG4Jxoss=";
+    hash = "sha256-T2SmFoK7o86q8l8BfWL8rQpw4QkSOJmEsftpRUj2BV4=";
   };
 
   nativeBuildInputs = [
