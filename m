From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbmail: 3.5.5 -> 3.5.6
Date: Mon, 20 Jul 2026 04:26:14 +0000
Message-ID: <543701.patch.d55dc77c6d51@nixpkgs.nixlore.dev>
In-Reply-To: <543701@nixpkgs.nixlore.dev>
References: <543701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543701/commits/d55dc77c6d514e725681ccdab745af30b40b0b1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbmail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbmail/package.nix b/pkgs/by-name/db/dbmail/package.nix
index 76d1f84bbf15..0e91786e2907 100644
--- a/pkgs/by-name/db/dbmail/package.nix
+++ b/pkgs/by-name/db/dbmail/package.nix
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dbmail";
-  version = "3.5.5";
+  version = "3.5.6";
 
   src = fetchFromGitHub {
     owner = "dbmail";
     repo = "dbmail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uoK+sj/CQ2CcliQ+vtE9Q3BWVbzpQ5MP8xHVIxe6w2o=";
+    hash = "sha256-Gmj9DdF3MF9FFjjHV8yQxuBSbEe2LzSqux0oDQmT6i0=";
   };
 
   nativeBuildInputs = [ pkg-config ];
