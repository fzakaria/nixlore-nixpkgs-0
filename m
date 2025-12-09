From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libucl: 0.9.2 -> 0.9.3
Date: Tue, 09 Dec 2025 14:10:32 +0000
Message-ID: <469300.patch.8d85ff76859a@nixpkgs.nixlore.dev>
In-Reply-To: <469300@nixpkgs.nixlore.dev>
References: <469300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469300/commits/8d85ff76859abc58ef4111fa892ac6a605367675
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libucl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libucl/package.nix b/pkgs/by-name/li/libucl/package.nix
index 620b933898b8..775e45fa5f33 100644
--- a/pkgs/by-name/li/libucl/package.nix
+++ b/pkgs/by-name/li/libucl/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libucl";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "vstakhov";
     repo = "libucl";
     rev = version;
-    sha256 = "sha256-esNEVBa660rl3Oo2SLaLrFThFkjbqtZ1r0tjMq3h6cM=";
+    sha256 = "sha256-dub829xZ10sJ5qwegYUiGoyAVLiwg44GKSzz+BMLJis=";
   };
 
   nativeBuildInputs = [
