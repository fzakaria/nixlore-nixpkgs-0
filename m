From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.15.20 -> 1.15.22
Date: Tue, 08 Dec 2026 18:01:42 +0000
Message-ID: <599510.patch.a5112f5f5de2@nixpkgs.nixlore.dev>
In-Reply-To: <599510@nixpkgs.nixlore.dev>
References: <599510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599510/commits/a5112f5f5de2d6bf481e583dcd52be1ac97fffef
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vencord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 3c94f4d07253..3665b58c98c7 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.15.20";
+  version = "1.15.22";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zvXwcq08Sjf0GoG+1/s+Pmn+hF41ZkP5wFjdFaCIa6w=";
+    hash = "sha256-cpMJLNVFCONAGSRxY7Mq5SLnvzD0pLl4GzqRwunR/ek=";
   };
 
   pnpmDeps = fetchPnpmDeps {
