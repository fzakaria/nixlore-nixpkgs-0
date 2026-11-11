From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypnotix: 5.7 -> 5.8
Date: Wed, 11 Nov 2026 12:50:04 +0000
Message-ID: <586699.patch.45e1349ed057@nixpkgs.nixlore.dev>
In-Reply-To: <586699@nixpkgs.nixlore.dev>
References: <586699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586699/commits/45e1349ed057397cbad201b4204eabb063378289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypnotix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypnotix/package.nix b/pkgs/by-name/hy/hypnotix/package.nix
index 46768d9fb0e9..6230bcc871f8 100644
--- a/pkgs/by-name/hy/hypnotix/package.nix
+++ b/pkgs/by-name/hy/hypnotix/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypnotix";
-  version = "5.7";
+  version = "5.8";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "hypnotix";
     tag = finalAttrs.version;
-    hash = "sha256-I0L2gZMofPM93JLZyU9Mn0WHNw8RNhncIfe2IE26Vxw=";
+    hash = "sha256-usTfPbLJiVZtXJ9T6XJqa32ygBa1f0E/1oMGbL/RKlw=";
   };
 
   patches = [
