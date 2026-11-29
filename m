From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade: 3.3.1 -> 3.3.2
Date: Sun, 29 Nov 2026 15:01:12 +0000
Message-ID: <595070.patch.c5df6b7d2f9c@nixpkgs.nixlore.dev>
In-Reply-To: <595070@nixpkgs.nixlore.dev>
References: <595070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595070/commits/c5df6b7d2f9c422c8770abf2958c07f1cccc3264
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index 152c70a86d4a..400c2254b77c 100644
--- a/pkgs/by-name/sl/slade/package.nix
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slade";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
     tag = finalAttrs.version;
-    hash = "sha256-z8fkNtqts/RVSjsQKX5YGtmDSt8TZw7QXagME1/MgiU=";
+    hash = "sha256-ZcMF4ISxYvQZyefDGw1/eB/ewoAy4Uq9M09yoApGpEc=";
   };
 
   patches = [ ./remove-fetchcontent.patch ];
