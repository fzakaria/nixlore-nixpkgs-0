From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transgui: 5.18.0-unstable-2026-02-24 -> 5.18.0-unstable-2026-08-09
Date: Sun, 12 Jul 2026 22:18:58 +0000
Message-ID: <541228.patch.25ad9c6c7013@nixpkgs.nixlore.dev>
In-Reply-To: <541228@nixpkgs.nixlore.dev>
References: <541228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541228/commits/25ad9c6c70134d80ff6490f36ec6b7ea4380d95d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transgui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/transgui/package.nix b/pkgs/by-name/tr/transgui/package.nix
index 5427785190a3..17e9ccf58dcf 100644
--- a/pkgs/by-name/tr/transgui/package.nix
+++ b/pkgs/by-name/tr/transgui/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "transgui";
-  version = "5.18.0-unstable-2026-02-24";
+  version = "5.18.0-unstable-2026-08-09";
 
   src = fetchFromGitHub {
     owner = "transmission-remote-gui";
     repo = "transgui";
-    rev = "da71b860d4920f7ab847a48bd8d804725ddbad7b";
-    hash = "sha256-ZrzC0Pnf4HXC/XqOCzPfhAhfUvuchW2CgX3izfQAALo=";
+    rev = "e115665974ba5bb8c869d309b4a55c844225fe50";
+    hash = "sha256-It6f1sMi3bxCLPi88r+Wz/lcrfV7CVLOyLccHbYa7yI=";
   };
 
   nativeBuildInputs = [
