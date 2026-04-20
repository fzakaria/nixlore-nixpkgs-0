From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2026-04-11 -> 0-unstable-2026-04-18
Date: Mon, 20 Apr 2026 09:44:01 +0000
Message-ID: <511698.patch.1f58f0fc4966@nixpkgs.nixlore.dev>
In-Reply-To: <511698@nixpkgs.nixlore.dev>
References: <511698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511698/commits/1f58f0fc4966e8f4422ff01db923ea999a9eaa10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 70c867ee72e7..4dc9ff7a40bc 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nu_scripts";
-  version = "0-unstable-2026-04-11";
+  version = "0-unstable-2026-04-18";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nu_scripts";
-    rev = "341154f469b0fbb5bc5b69e591ba97ebf0e58fdb";
-    hash = "sha256-94u6d6WyyyamUn4a4p8O9Ujl9R56p1JxthuS03B4auw=";
+    rev = "c5387bd60ca63d26885ee73ceb8a84160bc6ca6b";
+    hash = "sha256-QPKgVj5tWwgwspCQYwjPBJZLTHm2e3AuneOK+hI6qUg=";
   };
 
   installPhase = ''
