From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sonivox: 3.6.16 -> 4.0.0
Date: Sat, 10 Jan 2026 20:53:41 +0000
Message-ID: <478813.patch.375510b767e3@nixpkgs.nixlore.dev>
In-Reply-To: <478813@nixpkgs.nixlore.dev>
References: <478813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478813/commits/375510b767e340bfa4b072537355ed666bf8dc37
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonivox/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/so/sonivox/package.nix b/pkgs/by-name/so/sonivox/package.nix
index 32b37ce08d8e..073e0b39780b 100644
--- a/pkgs/by-name/so/sonivox/package.nix
+++ b/pkgs/by-name/so/sonivox/package.nix
@@ -7,22 +7,22 @@
 
 stdenv.mkDerivation rec {
   pname = "sonivox";
-  version = "3.6.16";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
-    owner = "pedrolcl";
+    owner = "EmbeddedSynth";
     repo = "sonivox";
-    rev = "v${version}";
-    hash = "sha256-2OWlm1GZI08OeiG3AswRyvguv9MUYo1dLo6QUPr3r3s=";
+    tag = "v${version}";
+    hash = "sha256-eOC/7R45X93Q9KKnP+/fyPMESOVyTnzpqnLHnDQwLnQ=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   meta = {
-    homepage = "https://github.com/pedrolcl/sonivox";
+    homepage = "https://github.com/EmbeddedSynth/sonivox";
     description = "MIDI synthesizer library";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.wegank ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
   };
 }
