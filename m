From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivy: 0.3.4 -> 0.4.0
Date: Thu, 18 Dec 2025 14:13:11 +0000
Message-ID: <472036.patch.fbe85505878d@nixpkgs.nixlore.dev>
In-Reply-To: <472036@nixpkgs.nixlore.dev>
References: <472036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472036/commits/fbe85505878d82700fb29d5cd4576c7338cb3c70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/iv/ivy/package.nix b/pkgs/by-name/iv/ivy/package.nix
index fa6007cec1e3..647c87ee7250 100644
--- a/pkgs/by-name/iv/ivy/package.nix
+++ b/pkgs/by-name/iv/ivy/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "ivy";
-  version = "0.3.4";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "robpike";
     repo = "ivy";
-    hash = "sha256-/Q929ZXv3F6MZ+FdWKfbThNDT3JpvQw7WLGnbmitdOg=";
+    hash = "sha256-O+CQUS2EYPnRf8AbL2arhF7m5vhPUnDFXJsYst9/Eqg=";
   };
 
   vendorHash = null;
