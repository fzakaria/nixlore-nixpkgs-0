From: "Aras14HD" <aras14k5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] musescore: 4.5.2-unstable-2025-07-03 -> 4.6.0
Date: Sun, 05 Oct 2025 09:53:55 +0000
Message-ID: <448796.patch.6e30a256ae3c@nixpkgs.nixlore.dev>
In-Reply-To: <448796@nixpkgs.nixlore.dev>
References: <448796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448796/commits/6e30a256ae3cff44b49e9982a7a584c6d32c83bf
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index d0dc6f529558..ad4de2c9c7d3 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "musescore";
-  version = "4.5.2-unstable-2025-07-03";
+  version = "4.6.0";
 
   src = fetchFromGitHub {
     owner = "musescore";
     repo = "MuseScore";
-    rev = "0ff2476af4e16286ee9f7cf2322715273a0117e0";
-    sha256 = "sha256-0ixQfAyAyRmuIrlPosCV/VucKJYYvxjL2o4pkVb5Sd8=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-+Kmx+jMbBaIzXdulj5tsusF0x9b6tZ6jOTjI+sLP1jU=";
   };
 
   cmakeFlags = [
