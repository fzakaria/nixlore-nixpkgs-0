From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejsonkms: 0.4.0 -> 0.4.1
Date: Wed, 25 Nov 2026 05:30:21 +0000
Message-ID: <592830.patch.3fa91813e791@nixpkgs.nixlore.dev>
In-Reply-To: <592830@nixpkgs.nixlore.dev>
References: <592830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592830/commits/3fa91813e791bae9641059f31106229cca292887
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejsonkms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejsonkms/package.nix b/pkgs/by-name/ej/ejsonkms/package.nix
index 96017b336473..3665e75cced3 100644
--- a/pkgs/by-name/ej/ejsonkms/package.nix
+++ b/pkgs/by-name/ej/ejsonkms/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejsonkms";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "envato";
     repo = "ejsonkms";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GTCLtr08jpx0j4KXyrqSVZkD0YTdN4Qpm8gZjPzYbjM=";
+    hash = "sha256-duqdbGxndB9qRCG9ys8rvRA42kMzzec+5TdqVMmptQ4=";
   };
 
-  vendorHash = "sha256-2v39BWX3b99yOrQI77j4I875Y6Su6/YyRpRFJ8iTgTI=";
+  vendorHash = "sha256-ar/nSS1ouo5a6QR+9veCHZ0XZsjb1dWAJwpam4MMbts=";
 
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
