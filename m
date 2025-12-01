From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siesta: 5.2.2 -> 5.4.1
Date: Mon, 01 Dec 2025 12:59:46 +0000
Message-ID: <466803.patch.d6fa34c1f2bc@nixpkgs.nixlore.dev>
In-Reply-To: <466803@nixpkgs.nixlore.dev>
References: <466803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466803/commits/d6fa34c1f2bc3d0780d1e0800a16576e7c5a6ee6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/siesta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/chemistry/siesta/default.nix b/pkgs/applications/science/chemistry/siesta/default.nix
index 348fdaee60f4..16f3c2efd82a 100644
--- a/pkgs/applications/science/chemistry/siesta/default.nix
+++ b/pkgs/applications/science/chemistry/siesta/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siesta";
-  version = "5.2.2";
+  version = "5.4.1";
 
   src = fetchFromGitLab {
     owner = "siesta-project";
     repo = "siesta";
     tag = finalAttrs.version;
-    hash = "sha256-pud8RlJAT+0TwyPRsbf5D/8FfLjZvPYPf84Xb7UH6os=";
+    hash = "sha256-tmuJRRW+DmLjHPQaG5yW+xS1t+JcQjUHngyw62S8VAc=";
     fetchSubmodules = true;
   };
 
