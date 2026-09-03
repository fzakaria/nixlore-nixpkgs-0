From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt-extras: 2026-05-04 -> 2026-11-05
Date: Thu, 03 Sep 2026 14:50:07 +0000
Message-ID: <559543.patch.dca8323a9c4e@nixpkgs.nixlore.dev>
In-Reply-To: <559543@nixpkgs.nixlore.dev>
References: <559543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559543/commits/dca8323a9c4e2e9b5d04561f9eb21a998e433753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt-extras/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
index 296c36bbfee1..ed5b6780cc0f 100644
--- a/pkgs/by-name/sb/sbt-extras/package.nix
+++ b/pkgs/by-name/sb/sbt-extras/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "sbt-extras";
-  rev = "aefe8ae5982ad5b4aee01fd11bc8c021b7888c1e";
-  version = "2026-05-04";
+  rev = "3753978124ced8fe1e1c50193368c16233606a05";
+  version = "2026-11-05";
 
   src = fetchFromGitHub {
     owner = "dwijnand";
     repo = "sbt-extras";
     inherit rev;
-    sha256 = "yJZ509OU7bZzG22BxEt3bs71Vlhz+9oOi13RWVhqE2M=";
+    sha256 = "uQcwWz9Wp6hIGRk24nnRBzyFTbbN6eo+3Q9+wda3C4Q=";
   };
 
   dontBuild = true;
