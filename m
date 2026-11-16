From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igir: 5.8.0 -> 5.8.1
Date: Mon, 16 Nov 2026 02:11:46 +0000
Message-ID: <588852.patch.b8dae92b3d82@nixpkgs.nixlore.dev>
In-Reply-To: <588852@nixpkgs.nixlore.dev>
References: <588852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588852/commits/b8dae92b3d82e12d59f74ed09fe49c956eef01fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igir/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
index 79ee1a7b9822..3a1cbce88f6f 100644
--- a/pkgs/by-name/ig/igir/package.nix
+++ b/pkgs/by-name/ig/igir/package.nix
@@ -18,16 +18,16 @@
 
 buildNpmPackage rec {
   pname = "igir";
-  version = "5.8.0";
+  version = "5.8.1";
 
   src = fetchFromGitHub {
     owner = "emmercm";
     repo = "igir";
     rev = "v${version}";
-    hash = "sha256-W7P2G6sjiuw1sCY3H/TwlVel3CErXqteulJszxGK4Tc=";
+    hash = "sha256-CBzmHLXNqfDLvUjq5sJ3jkUK461Y5YCaBo+Z5KMX488=";
   };
 
-  npmDepsHash = "sha256-1QN5YZx6GCs+eKZmXdyqarvubSpDjh4ID63P339gIdQ=";
+  npmDepsHash = "sha256-qFYn9WW6BEs9A/Yc5v4PnBikPcqNHGMYYKFHwVcreb0=";
 
   # I have no clue why I have to do this
   postPatch = ''
