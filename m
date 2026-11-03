From: =?utf-8?q?Florian_H=C3=BCbner?= <fhuebner@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciiquarium-transparent: 1.6 -> 1.8
Date: Tue, 03 Nov 2026 19:58:34 +0000
Message-ID: <582806.patch.ca3cb5057bc1@nixpkgs.nixlore.dev>
In-Reply-To: <582806@nixpkgs.nixlore.dev>
References: <582806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582806/commits/ca3cb5057bc10a2a8c11e77e81dd498defb43077
X-GitHub-Login: nothub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciiquarium-transparent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asciiquarium-transparent/package.nix b/pkgs/by-name/as/asciiquarium-transparent/package.nix
index bc18abe19e21..4bc1226c1604 100644
--- a/pkgs/by-name/as/asciiquarium-transparent/package.nix
+++ b/pkgs/by-name/as/asciiquarium-transparent/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "asciiquarium-transparent";
-  version = "1.6";
+  version = "1.8";
 
   src = fetchFromGitHub {
     owner = "nothub";
     repo = "asciiquarium";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-p9P9sJZhcNdlIxyz5ulFXFrwJaE7b48D4aWeoTWmIgk=";
+    hash = "sha256-RAZP0UEvu4VdAGvJvsrKcRpgfau8yYCE7rHfQlSJgFU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
