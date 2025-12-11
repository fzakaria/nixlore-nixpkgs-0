From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alterx: 0.0.6 -> 0.1.0
Date: Thu, 11 Dec 2025 21:07:06 +0000
Message-ID: <469973.patch.fb63352c50f9@nixpkgs.nixlore.dev>
In-Reply-To: <469973@nixpkgs.nixlore.dev>
References: <469973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469973/commits/fb63352c50f90792b02e7f056dc897d8f49deda4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alterx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alterx/package.nix b/pkgs/by-name/al/alterx/package.nix
index f6c4d776b438..ed3fec286e6b 100644
--- a/pkgs/by-name/al/alterx/package.nix
+++ b/pkgs/by-name/al/alterx/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "alterx";
-  version = "0.0.6";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "alterx";
     tag = "v${version}";
-    hash = "sha256-IjCK0TVZOBegNdfpqOFoOTuj8KtmCuIqNPvcIa1vSo0=";
+    hash = "sha256-aqCsPv+vxO45SwUXwicjQdGNq+Ad4awiF/wwGlPETDU=";
   };
 
-  vendorHash = "sha256-aTA5KGeYmJnbVRbEhT9LigQoJFLD17q9spzBV4BGhNw=";
+  vendorHash = "sha256-13ODJNo6xbQkubaGJT3svFbOLbdsHluTCp1Gom+jYeU=";
 
   meta = {
     description = "Fast and customizable subdomain wordlist generator using DSL";
