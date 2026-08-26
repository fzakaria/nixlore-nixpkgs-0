From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgfplots: 1.18.2 -> 1.18.3
Date: Wed, 26 Aug 2026 15:46:59 +0000
Message-ID: <556769.patch.3b02625d8b0f@nixpkgs.nixlore.dev>
In-Reply-To: <556769@nixpkgs.nixlore.dev>
References: <556769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556769/commits/3b02625d8b0fef27d95769a45205d11838a267dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgfplots/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgfplots/package.nix b/pkgs/by-name/pg/pgfplots/package.nix
index 10d340ca5d18..6bf8535ad82d 100644
--- a/pkgs/by-name/pg/pgfplots/package.nix
+++ b/pkgs/by-name/pg/pgfplots/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pgfplots";
-  version = "1.18.2";
+  version = "1.18.3";
 
   src = fetchFromGitHub {
     owner = "pgf-tikz";
     repo = "pgfplots";
     tag = finalAttrs.version;
-    hash = "sha256-Qw7H/oCZDtqm6sdCfwDm9SbIxdoemmhj/XCaHZf5/5c=";
+    hash = "sha256-QKXPhZBnyjUQQDMW4+hKSQf9ea97zIr7RDx7nXPjGpU=";
   };
 
   installPhase = ''
