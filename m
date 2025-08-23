From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sladeUnstable: 3.2.7-unstable-2025-08-08 -> 3.2.7-unstable-2025-08-19
Date: Sat, 23 Aug 2025 10:06:53 +0000
Message-ID: <436148.patch.b6c00a3a5995@nixpkgs.nixlore.dev>
In-Reply-To: <436148@nixpkgs.nixlore.dev>
References: <436148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436148/commits/b6c00a3a599599bf61492b77fc076b8c6f76b700
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index baded118f8d7..aa1b89544902 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.7-unstable-2025-08-08";
+  version = "3.2.7-unstable-2025-08-19";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "e39df3a8809508bede6d0342932d0cb8f8a440f2";
-    hash = "sha256-BZllLj50LpUntpYWyUBI9K64wb7vHTwBWzW20GeJRXQ=";
+    rev = "62467e4ea9f41ac04e28bfed266731da22ff874c";
+    hash = "sha256-c32y2/u4HBH9AcUyacTUFrvzyWr0lz7dnsXmRRjlt2E=";
   };
 
   nativeBuildInputs = [
