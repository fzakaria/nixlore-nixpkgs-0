From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixxx: 2.5.4 -> 2.5.6
Date: Fri, 27 Mar 2026 19:50:24 +0000
Message-ID: <504215.patch.ca748a823ae1@nixpkgs.nixlore.dev>
In-Reply-To: <504215@nixpkgs.nixlore.dev>
References: <504215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504215/commits/ca748a823ae16b5d5085f96d2f1c018075af7097
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mixxx/package.nix b/pkgs/by-name/mi/mixxx/package.nix
index 9a209abc01b2..56fe90569eef 100644
--- a/pkgs/by-name/mi/mixxx/package.nix
+++ b/pkgs/by-name/mi/mixxx/package.nix
@@ -51,13 +51,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixxx";
-  version = "2.5.4";
+  version = "2.5.6";
 
   src = fetchFromGitHub {
     owner = "mixxxdj";
     repo = "mixxx";
     rev = finalAttrs.version;
-    hash = "sha256-D/+ys7VE2/xHUiDG80/voc1BFxwp9M0V89gPWy57XA0=";
+    hash = "sha256-G4jRr6MyXov6j6rtF9Lulk1HmyMXdmPq9JsoY6dyVXU=";
   };
 
   # Should be removed when bumping to 2.6.x
