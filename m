From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejsonkms: 0.3.5 -> 0.4.0
Date: Thu, 12 Nov 2026 18:33:34 +0000
Message-ID: <587304.patch.dac41df2fc3a@nixpkgs.nixlore.dev>
In-Reply-To: <587304@nixpkgs.nixlore.dev>
References: <587304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587304/commits/dac41df2fc3a2c95646bf4186a43411e173e25d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejsonkms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejsonkms/package.nix b/pkgs/by-name/ej/ejsonkms/package.nix
index baadfe22d6d1..96017b336473 100644
--- a/pkgs/by-name/ej/ejsonkms/package.nix
+++ b/pkgs/by-name/ej/ejsonkms/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejsonkms";
-  version = "0.3.5";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "envato";
     repo = "ejsonkms";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LW471u99QMHQ3r/LooUxEEFgjQq41TIJ/uRd48hSavg=";
+    hash = "sha256-GTCLtr08jpx0j4KXyrqSVZkD0YTdN4Qpm8gZjPzYbjM=";
   };
 
-  vendorHash = "sha256-wwyyBPSkAqTdpDdI++KMKDiDN+Mz89oMqbO6eokSb6s=";
+  vendorHash = "sha256-2v39BWX3b99yOrQI77j4I875Y6Su6/YyRpRFJ8iTgTI=";
 
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
