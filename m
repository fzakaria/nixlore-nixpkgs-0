From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysqltuner: 2.9.1 -> 2.9.4
Date: Sun, 23 Aug 2026 01:08:00 +0000
Message-ID: <555571.patch.2eb796052ecb@nixpkgs.nixlore.dev>
In-Reply-To: <555571@nixpkgs.nixlore.dev>
References: <555571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555571/commits/2eb796052ecbabfaf9f4aa56b953707b30d11210
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysqltuner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysqltuner/package.nix b/pkgs/by-name/my/mysqltuner/package.nix
index 085642daed19..049074a75554 100644
--- a/pkgs/by-name/my/mysqltuner/package.nix
+++ b/pkgs/by-name/my/mysqltuner/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysqltuner";
-  version = "2.9.1";
+  version = "2.9.4";
 
   src = fetchFromGitHub {
     owner = "major";
     repo = "MySQLTuner-perl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-F874Pf3FpaGjuv0GIe7u5/ntH/6S4hwg2GbCnPB/SzU=";
+    hash = "sha256-HkqBZ7rMuUdv1DSeCEF9R/lt6i+Ug9wLsCbOA5IPhIY=";
   };
 
   postPatch = ''
