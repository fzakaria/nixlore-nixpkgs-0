From: "Mathijs" <79464596+CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uemacs: 4.0-unstable-2018-07-19 -> 4.0-unstable-2021-30-03
Date: Tue, 12 May 2026 07:31:02 +0000
Message-ID: <519291.patch.c40bd77c86dc@nixpkgs.nixlore.dev>
In-Reply-To: <519291@nixpkgs.nixlore.dev>
References: <519291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519291/commits/c40bd77c86dcbd6d3cf7e0d2c69a7f7609c9a489
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uemacs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ue/uemacs/package.nix b/pkgs/by-name/ue/uemacs/package.nix
index 2dc8d2641b65..2f49c98110f3 100644
--- a/pkgs/by-name/ue/uemacs/package.nix
+++ b/pkgs/by-name/ue/uemacs/package.nix
@@ -7,12 +7,12 @@
 
 gccStdenv.mkDerivation {
   pname = "uemacs";
-  version = "4.0-unstable-2018-07-19";
+  version = "4.0-unstable-2021-30-03";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git";
-    rev = "1cdcf9df88144049750116e36fe20c8c39fa2517";
-    hash = "sha256-QSouqZiBmKBU6FqRRfWtTGRIl5sqJ8tVPYwdytt/43w=";
+    rev = "1c1b25ef723c952ca557cb5ff6d8db159ef1d4bc";
+    hash = "sha256-NN3FpeHycPyIhJuEcRm7IO4n+mvAAhxecqSCTuw2elA=";
   };
 
   buildInputs = [ ncurses ];
