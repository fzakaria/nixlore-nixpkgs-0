From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simgrid: 4.0 -> 4.1
Date: Wed, 12 Nov 2025 12:44:57 +0000
Message-ID: <460913.patch.3869949c4da8@nixpkgs.nixlore.dev>
In-Reply-To: <460913@nixpkgs.nixlore.dev>
References: <460913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460913/commits/3869949c4da810f6ccc87c2531b4bfd9126e1c6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simgrid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simgrid/package.nix b/pkgs/by-name/si/simgrid/package.nix
index a430252abcd3..2188b05e64e7 100644
--- a/pkgs/by-name/si/simgrid/package.nix
+++ b/pkgs/by-name/si/simgrid/package.nix
@@ -31,14 +31,14 @@
 
 stdenv.mkDerivation rec {
   pname = "simgrid";
-  version = "4.0";
+  version = "4.1";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "simgrid";
     repo = "simgrid";
     rev = "v${version}";
-    sha256 = "sha256-wRyUeXx8mvrwBLoj8nHNdjJuUjYfWoXuZS1+E7lmCLc=";
+    sha256 = "sha256-d5yzlR2uo//EcFtqhNUU2q/RCwBiXrRNUAMkEbA49ZQ=";
   };
 
   propagatedBuildInputs = [ boost ];
