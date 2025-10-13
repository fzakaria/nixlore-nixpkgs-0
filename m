From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monero-gui: 0.18.4.2 -> 0.18.4.3
Date: Mon, 13 Oct 2025 09:21:19 +0000
Message-ID: <451610.patch.8d0ceda1d39e@nixpkgs.nixlore.dev>
In-Reply-To: <451610@nixpkgs.nixlore.dev>
References: <451610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451610/commits/8d0ceda1d39e187dcc21dd964f6ba116c942dcf0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d07fbe6b3a97bf5f7ca82dad6cb236cb4c8cd98)
---
 pkgs/by-name/mo/monero-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index 4d56bd6bec84..a607427dda0e 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "monero-gui";
-  version = "0.18.4.2";
+  version = "0.18.4.3";
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero-gui";
     rev = "v${version}";
-    hash = "sha256-FKQrB47q791lDaomI5A10qw1oGh5zp9TFPpFoX2ZAmc=";
+    hash = "sha256-uByiwIyR1pVmIrmu0Jdwb7aZE07hop4bP+PuEvJaIrE=";
   };
 
   nativeBuildInputs = [
