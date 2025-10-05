From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otto-matic: 4.0.1-unstable-2025-04-27 -> 4.0.1-unstable-2025-09-28
Date: Sun, 05 Oct 2025 08:09:37 +0000
Message-ID: <448764.patch.4813fb439b97@nixpkgs.nixlore.dev>
In-Reply-To: <448764@nixpkgs.nixlore.dev>
References: <448764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448764/commits/4813fb439b9727c02ee5c9ac640bfd1f0938ddef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otto-matic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ot/otto-matic/package.nix b/pkgs/by-name/ot/otto-matic/package.nix
index f58ce12e8bd4..5f0718b2b430 100644
--- a/pkgs/by-name/ot/otto-matic/package.nix
+++ b/pkgs/by-name/ot/otto-matic/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "OttoMatic";
-  version = "4.0.1-unstable-2025-04-27";
+  version = "4.0.1-unstable-2025-09-28";
 
   src = fetchFromGitHub {
     owner = "jorio";
     repo = "OttoMatic";
-    rev = "69f0111d1768abe56498bf8121f0f9cbc85aedd3";
-    hash = "sha256-7RpEVL3tNhEhkZYVjgsI6S+CQfyiz/ukroldrtohA4k=";
+    rev = "636056a92c1f276a5af5c3dc7df5c3cb952fd47a";
+    hash = "sha256-nSLa/g1irZY9uU7lZkeT9C0iNPgBuD5wm1AxIrIzG54=";
     fetchSubmodules = true;
   };
 
