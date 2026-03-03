From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publicsuffix-list: 0-unstable-2026-01-25 -> 0-unstable-2026-03-02
Date: Tue, 03 Mar 2026 21:06:46 +0000
Message-ID: <496336.patch.b19adf963644@nixpkgs.nixlore.dev>
In-Reply-To: <496336@nixpkgs.nixlore.dev>
References: <496336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496336/commits/b19adf963644f68ee85b7c5ab9fec0de8eafa822
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publicsuffix-list/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/publicsuffix-list/package.nix b/pkgs/by-name/pu/publicsuffix-list/package.nix
index 2dec4a7efbda..daac120ca5eb 100644
--- a/pkgs/by-name/pu/publicsuffix-list/package.nix
+++ b/pkgs/by-name/pu/publicsuffix-list/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "publicsuffix-list";
-  version = "0-unstable-2026-01-25";
+  version = "0-unstable-2026-03-02";
 
   src = fetchFromGitHub {
     owner = "publicsuffix";
     repo = "list";
-    rev = "6c40921fc61160568b101aff506d548ba3300ba6";
-    hash = "sha256-BOSau54FwCHNLordlN0+I708acXSogjnfKINpfMeYcc=";
+    rev = "7ef6384612e1b48bb8b6023716cc9a493ac25d8a";
+    hash = "sha256-AVVRW373eC2YpsoeuefSv8y+MMp7UfHrd0aXLEiLpsY=";
   };
 
   dontBuild = true;
