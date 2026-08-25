From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ethercat: 1.6.10 -> 1.6.13
Date: Tue, 25 Aug 2026 18:56:45 +0000
Message-ID: <556492.patch.512b4f17d6d8@nixpkgs.nixlore.dev>
In-Reply-To: <556492@nixpkgs.nixlore.dev>
References: <556492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556492/commits/512b4f17d6d8a452b0643ce3ebaa9a48e5a3a917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 4f9154e655aa..6823f9aa4939 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ethercat";
-  version = "1.6.10";
+  version = "1.6.13";
 
   src = fetchFromGitLab {
     owner = "etherlab.org";
     repo = "ethercat";
     tag = finalAttrs.version;
-    hash = "sha256-ZlvlWSZz7oWMvl3XorS2lb4i33RRv8dBwOe2uLDeOjQ=";
+    hash = "sha256-84CCN8FMaqhQM4ysLXvUlYIu7NLsIjeoj7qrVweODUI=";
   };
 
   separateDebugInfo = true;
