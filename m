From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmrpflash: 0.9.27 -> 0.9.28
Date: Tue, 10 Nov 2026 14:41:46 +0000
Message-ID: <586158.patch.b0742b6ed764@nixpkgs.nixlore.dev>
In-Reply-To: <586158@nixpkgs.nixlore.dev>
References: <586158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586158/commits/b0742b6ed764c4d29f914a32aa6e76d5008e8cbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmrpflash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nm/nmrpflash/package.nix b/pkgs/by-name/nm/nmrpflash/package.nix
index c4a9ecf5e62a..610601bcf6a8 100644
--- a/pkgs/by-name/nm/nmrpflash/package.nix
+++ b/pkgs/by-name/nm/nmrpflash/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmrpflash";
-  version = "0.9.27";
+  version = "0.9.28";
 
   src = fetchFromGitHub {
     owner = "jclehner";
     repo = "nmrpflash";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YkkDvr/wgUFpJ8kp15hlU9iHdfefxQCbyrpT2jAjJro=";
+    hash = "sha256-sT6sYJf4kPdflQm0Op4yKqu/mBNO+pGILzsF9mfEe/Q=";
   };
 
   nativeBuildInputs = [ pkg-config ];
