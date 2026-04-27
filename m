From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supernovas: 1.5.1 -> 1.6.0
Date: Mon, 27 Apr 2026 08:37:04 +0000
Message-ID: <513920.patch.ff036ca1d297@nixpkgs.nixlore.dev>
In-Reply-To: <513920@nixpkgs.nixlore.dev>
References: <513920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513920/commits/ff036ca1d29784985f7c42247b469ffe8a77def3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supernovas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/supernovas/package.nix b/pkgs/by-name/su/supernovas/package.nix
index 2131b42e4c9f..28d5ec143abc 100644
--- a/pkgs/by-name/su/supernovas/package.nix
+++ b/pkgs/by-name/su/supernovas/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "supernovas";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "smithsonian";
     repo = "supernovas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2M5gBtjCPdVpLU5YsUWVJoRH1YWMZ48ADHwwc3ZJRPk=";
+    hash = "sha256-sLGl9Lh7bpvxhQ568kmwOMgVxFhH2lDRY/ftX6Oqm2w=";
   };
 
   nativeBuildInputs = [
