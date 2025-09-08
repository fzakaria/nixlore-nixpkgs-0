From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: 3.2.7-unstable-2025-08-19 -> 3.2.7-unstable-2025-09-03
Date: Mon, 08 Sep 2025 23:56:43 +0000
Message-ID: <441338.patch.b63986ceef8b@nixpkgs.nixlore.dev>
In-Reply-To: <441338@nixpkgs.nixlore.dev>
References: <441338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441338/commits/b63986ceef8b002e81b6c0d63cc6a4bb4ede6257
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index d9b7d2b05bc2..c3f8535e8300 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.7-unstable-2025-08-19";
+  version = "3.2.7-unstable-2025-09-03";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "62467e4ea9f41ac04e28bfed266731da22ff874c";
-    hash = "sha256-c32y2/u4HBH9AcUyacTUFrvzyWr0lz7dnsXmRRjlt2E=";
+    rev = "00dc589de708595013cefd42397f7a890b269e68";
+    hash = "sha256-w+ZBchsGNUCFXnkcNstNrhe7Bu0vNRrzVYEK/NSfIts=";
   };
 
   nativeBuildInputs = [
