From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monit: 5.35.2 -> 6.0.0
Date: Tue, 16 Jun 2026 00:43:07 +0000
Message-ID: <532144.patch.23e9e209ee42@nixpkgs.nixlore.dev>
In-Reply-To: <532144@nixpkgs.nixlore.dev>
References: <532144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532144/commits/23e9e209ee425f90835325555bee864f25b84c7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monit/package.nix b/pkgs/by-name/mo/monit/package.nix
index 894d70aeb2cd..172a972bce20 100644
--- a/pkgs/by-name/mo/monit/package.nix
+++ b/pkgs/by-name/mo/monit/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monit";
-  version = "5.35.2";
+  version = "6.0.0";
 
   src = fetchurl {
     url = "https://mmonit.com/monit/dist/monit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Tf71QynmPZdyqeHDasmbxBFzt5lj3A2CNfLDL0ueB48=";
+    hash = "sha256-3azSqBIK6yNR5Ehu4EoXeCtQBK7pnyBB2Cm8Tc8qWzs=";
   };
 
   nativeBuildInputs = [
