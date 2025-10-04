From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] uniscii: replace link with actual licenses
Date: Sat, 04 Oct 2025 14:58:35 +0000
Message-ID: <448555.patch.94d7541775b1@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/94d7541775b1c0a4268d11bf4fa5148176ad620f
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unscii/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unscii/package.nix b/pkgs/by-name/un/unscii/package.nix
index b622a5fd95cc..41cc2f470479 100644
--- a/pkgs/by-name/un/unscii/package.nix
+++ b/pkgs/by-name/un/unscii/package.nix
@@ -80,7 +80,11 @@ stdenv.mkDerivation rec {
     description = "Bitmapped character-art-friendly Unicode fonts";
     # Basically GPL2+ with font exception — because of the Unifont-augmented
     # version. The reduced version is public domain.
-    license = "http://unifoundry.com/LICENSE.txt";
+    license = with lib.licenses; [
+      gpl2Plus
+      fontException
+      ofl
+    ];
     maintainers = [ lib.maintainers.raskin ];
     homepage = "http://viznut.fi/unscii/";
   };
