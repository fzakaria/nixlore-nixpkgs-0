From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-terminal: 0.17.0-alpha -> 0.17.6
Date: Sat, 22 Aug 2026 12:15:30 +0000
Message-ID: <555376.patch.b8240069dd9e@nixpkgs.nixlore.dev>
In-Reply-To: <555376@nixpkgs.nixlore.dev>
References: <555376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555376/commits/b8240069dd9ecad0dbc2f864b4fd8e9dd18d4dec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index 9bd9244214f7..0d1467e57048 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -23,12 +23,12 @@
 
 buildGoModule rec {
   pname = "lightning-terminal";
-  version = "0.17.0-alpha";
+  version = "0.17.6";
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lightning-terminal";
     tag = "v${version}";
-    hash = "sha256-TjvQaKT2+n08efm+hRImmyFkvoyl0hfyw3dgtm6S/gk=";
+    hash = "sha256-aERM4ffQg64CI9kVjIhE3ZUlYvg/m3EU/tujdQ88yPo=";
     leaveDotGit = true;
     # Populate values that require us to use git.
     postFetch = ''
@@ -41,7 +41,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-VaXYBl6upod1fI86C7SzWD0Er2T81dZzaaBoFWTEoJc=";
+  vendorHash = "sha256-HpyDI1NScVnmr7J/0un7zbJ2E1Mlhhl3PbzL9qXHM5o=";
 
   buildInputs = [ lightning-app ];
   postUnpack = ''
@@ -171,7 +171,7 @@ buildGoModule rec {
     version = "0.0.1";
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/app/yarn.lock";
-      hash = "sha256-EJwrnsIBwLKDI3mF54EjLvaKu1PYKKLXed9SKKwUZNA=";
+      hash = "sha256-zi80wfyvtVGtql9tO5m5BZ/I0sECzp6akvDoBBDLn+M=";
     };
 
     # Remove this command from package.json. It requires Git and it is not
