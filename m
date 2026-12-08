From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.22 -> 3.3.24
Date: Tue, 08 Dec 2026 10:47:26 +0000
Message-ID: <599182.patch.bb8903feb5b2@nixpkgs.nixlore.dev>
In-Reply-To: <599182@nixpkgs.nixlore.dev>
References: <599182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599182/commits/bb8903feb5b2a29f2d038e98e61f3857b957e8be
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index be423575cee5..e51bacb7f0bb 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.22";
+  version = "3.3.24";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-plvVOc/9JYQAsb3c2ReId8AZRQ3DWSZ0/Bh+qzV9xsk=";
+    hash = "sha256-j/rIRxG3zyIvFxKSR/6A3nnZgPJqtI5pl/KfOMPlOlc=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-t8IblXOfW8C8m1LPFhi3CtWYqkgIZLcUj0oz8z9GXAU=";
+    hash = "sha256-Rq4CzuFN7esekOyhD+JMhjyI6+ufW/BbaDbQdDpCrjk=";
   };
 
   nativeBuildInputs = [
