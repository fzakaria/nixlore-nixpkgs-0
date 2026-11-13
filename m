From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbmate: 2.37.0 -> 2.38.1
Date: Fri, 13 Nov 2026 12:14:30 +0000
Message-ID: <587643.patch.414f2710a5d3@nixpkgs.nixlore.dev>
In-Reply-To: <587643@nixpkgs.nixlore.dev>
References: <587643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587643/commits/414f2710a5d303ca85546b3cbff83982f51aea3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbmate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/db/dbmate/package.nix b/pkgs/by-name/db/dbmate/package.nix
index 5182ed769b6f..0fdc96425766 100644
--- a/pkgs/by-name/db/dbmate/package.nix
+++ b/pkgs/by-name/db/dbmate/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dbmate";
-  version = "2.37.0";
+  version = "2.38.1";
 
   src = fetchFromGitHub {
     owner = "amacneil";
     repo = "dbmate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PlPS6bPfKjVzRxR78etDAPZxBfWcMbTCqPY5S79/XAc=";
+    hash = "sha256-XKeft6c1gyD0atrjURDkuW4JI1B7/jh0q/ccfsbzj7w=";
   };
 
-  vendorHash = "sha256-3Sc9nKNX8xWRAQ7Vtz5IEtNTs6MHVN8yoKOy+p2r7XY=";
+  vendorHash = "sha256-p2J9lpTIvTItCTQG9Q4MNA78267oQC0PNgb+Saor+5Q=";
 
   tags = [ "fts5" ];
 
