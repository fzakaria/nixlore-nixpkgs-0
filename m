From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdrview: 0.1.4 -> 0.1.5
Date: Tue, 07 Oct 2025 23:11:41 +0000
Message-ID: <449701.patch.158a7a2b90e1@nixpkgs.nixlore.dev>
In-Reply-To: <449701@nixpkgs.nixlore.dev>
References: <449701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449701/commits/158a7a2b90e1dcaee69fb3c9523679d22f226008
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdrview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rd/rdrview/package.nix b/pkgs/by-name/rd/rdrview/package.nix
index f9e8796b588c..7622fcfdb3af 100644
--- a/pkgs/by-name/rd/rdrview/package.nix
+++ b/pkgs/by-name/rd/rdrview/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdrview";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "eafer";
     repo = "rdrview";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wYeDtgfq6/W92WguPh9wiFaxR7CWSfLnfqTX1N7eT10=";
+    hash = "sha256-5BtXwtVvenzTm6JEGh4oSlQQrcwLCWXnlykhfPFhuIQ=";
   };
 
   buildInputs = [
