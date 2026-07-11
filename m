From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gambit-project: 16.6.0 -> 16.7.0
Date: Sat, 11 Jul 2026 14:44:53 +0000
Message-ID: <540770.patch.018c3d8271fd@nixpkgs.nixlore.dev>
In-Reply-To: <540770@nixpkgs.nixlore.dev>
References: <540770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540770/commits/018c3d8271fddba04666552bebe22f20b1ddf243
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gambit-project/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
index e572321cdf94..3f5289d6eb11 100644
--- a/pkgs/by-name/ga/gambit-project/package.nix
+++ b/pkgs/by-name/ga/gambit-project/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gambit-project";
-  version = "16.6.0";
+  version = "16.7.0";
 
   src = fetchFromGitHub {
     owner = "gambitproject";
     repo = "gambit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4jtyFQVtde8ilTn5W/E6adQwX3fwC5T7EJU63mD2zM8=";
+    hash = "sha256-9biCpiUhFDbNHCibJgQl+tiyHiPKbkMa/N2twHOc9tg=";
   };
 
   nativeBuildInputs = [ autoreconfHook ] ++ lib.optional withGui wxwidgets_3_1;
